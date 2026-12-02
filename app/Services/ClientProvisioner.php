<?php

namespace App\Services;

use App\Models\Client;
use App\Models\Role;
use App\Models\User;
use App\Support\PermissionCatalog;
use Illuminate\Support\Facades\DB;
use Spatie\Permission\Models\Permission;
use Spatie\Permission\PermissionRegistrar;

/**
 * Sets up new clients: their default roles and their first admin account.
 */
class ClientProvisioner
{
    /** Make sure every catalog permission exists. Safe to run repeatedly. */
    public function syncPermissions(): void
    {
        foreach (PermissionCatalog::PERMISSIONS as $name) {
            Permission::findOrCreate($name, 'web');
        }

        app(PermissionRegistrar::class)->forgetCachedPermissions();
    }

    /**
     * Create the client's default roles. Roles that already exist are left
     * untouched, so a client's own changes to them survive re-seeding.
     */
    public function provisionRoles(Client $client): void
    {
        $this->syncPermissions();

        $roles = PermissionCatalog::DEFAULT_ROLES;

        if ($client->is_super) {
            $roles = [PermissionCatalog::SUPER_ADMIN_ROLE => []] + $roles;
        }

        with_permissions_team($client->id, function () use ($client, $roles) {
            foreach ($roles as $name => $permissions) {
                $role = Role::findOrCreate($name, 'web');

                if ($role->wasRecentlyCreated) {
                    $role->syncPermissions($permissions ?? PermissionCatalog::assignableTo($client->is_super));
                }
            }
        });

        app(PermissionRegistrar::class)->forgetCachedPermissions();
    }

    /**
     * Create a client together with its default roles and first admin user.
     *
     * @param  array<string, mixed>  $clientAttributes
     * @param  array{name: string, email: string, password: string}  $admin
     */
    public function create(array $clientAttributes, array $admin): Client
    {
        return DB::transaction(function () use ($clientAttributes, $admin) {
            $client = Client::create($clientAttributes);

            $this->provisionRoles($client);

            $user = new User([
                'name' => $admin['name'],
                'email' => $admin['email'],
                'password' => $admin['password'],
                'locale' => config('app.locale'),
                'is_active' => true,
            ]);
            $user->client_id = $client->id;
            $user->email_verified_at = now();
            $user->save();

            $user->syncClientRoles('admin');

            return $client;
        });
    }
}
