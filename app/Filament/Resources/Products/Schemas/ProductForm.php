<?php

namespace App\Filament\Resources\Products\Schemas;

use Filament\Forms\Components\Select;
use Filament\Forms\Components\TextInput;
use Filament\Schemas\Schema;

class ProductForm
{
    public static function configure(Schema $schema): Schema
    {
        return $schema
            ->components([
                Select::make('provider_id')
                    ->label('Магазин')
                    ->relationship('provider', 'name')
                    ->required(),
                Select::make('category_id')
                    ->label('Категория')
                    ->relationship('category', 'name')
                    ->searchable()
                    ->preload(),
                TextInput::make('external_id')
                    ->label('ID товара в магазине')
                    ->required(),
                TextInput::make('name')
                    ->label('Название')
                    ->maxLength(500)
                    ->required(),
                TextInput::make('url')
                    ->label('Ссылка на товар')
                    ->maxLength(500)
                    ->url(),
                TextInput::make('image_url')
                    ->label('Ссылка на изображение')
                    ->maxLength(500)
                    ->url(),
                TextInput::make('brand')
                    ->label('Бренд'),
                TextInput::make('unit')
                    ->label('Единица / размер')
                    ->maxLength(50),
                TextInput::make('silpo_url')
                    ->label('Слаг')
                    ->placeholder('Слаг товара в Сільпо'),
                TextInput::make('tavriav_url')
                    ->label('Слаг')
                    ->placeholder('Слаг товара в Таврии'),
            ]);
    }
}
