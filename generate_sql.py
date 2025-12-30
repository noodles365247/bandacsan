
with open('images_data.sql', 'w', encoding='utf-8') as f:
    f.write("INSERT INTO `images` (`product_id`, `url`, `main`) VALUES \n")
    for i in range(1, 31):
        # Image 1 (Main)
        f.write(f"({i}, 'https://loremflickr.com/600/400/food?lock={i}', 1),\n")
        # Image 2
        f.write(f"({i}, 'https://loremflickr.com/600/400/food?lock={i+100}', 0),\n")
        # Image 3
        sep = "," if i < 30 else ";"
        f.write(f"({i}, 'https://loremflickr.com/600/400/food?lock={i+200}', 0){sep}\n")
