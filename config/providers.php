<?php
// config/providers.php
return [
    'parsers' => [
        'atb' => App\Services\Parsers\AtbParser::class,
    ],
    'skip_parents' => [
        'atb' => ['388-aktsiya-7-dniv'],
    ],
    'http' => [
        'headers' => [
            'User-Agent' => 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36',
            'Accept-Language' => 'uk-UA,uk;q=0.9',
        ],
    ],
];
