<?php

namespace App\Support;

class MenuRegistry
{
    private array $items = [];

    /** @param array{label:string, route:string, permission?:string, active?:string} $item */
    public function add(array $item): void
    {
        $this->items[] = $item;
    }

    public function all(): array
    {
        return $this->items;
    }
}