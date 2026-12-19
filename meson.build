project(
  'smoke',
  'c',
  version: '0.1.0',
  license: 'MIT',
  default_options: [
    'c_std=c11',
    'warning_level=3',
  ],
)

smoke = executable('smoke', 'main.c')
test('smoke', smoke)