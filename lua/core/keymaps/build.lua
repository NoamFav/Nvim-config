return {
	-- Maven. <leader>m is overseer's make/42 territory (make.lua), this is <leader>j
	{ "<leader>ji", ":!mvn clean install<CR>", desc = "Maven: clean install" },
	{ "<leader>jk", ":!mvn clean package<CR>", desc = "Maven: clean package" },
	{ "<leader>jc", ":!mvn clean<CR>", desc = "Maven: clean" },
	{ "<leader>jt", ":!mvn test<CR>", desc = "Maven: test" },
	{ "<leader>je", ":!mvn exec:exec<CR>", desc = "Maven: exec" },
	{ "<leader>jf", ":!mvn javafx:run<CR>", desc = "Maven: JavaFX run" },
	{ "<leader>jd", ":!mvn javadoc:javadoc<CR>", desc = "Maven: javadoc" },

	-- CMake
	{ "<leader>cc", ":!cmake .<CR>", desc = "CMake: configure" },
	{ "<leader>cm", ":!cmake --build .<CR>", desc = "CMake: build" },
	{ "<leader>cr", ":!cmake --build . --target run<CR>", desc = "CMake: build & run" },
	{ "<leader>ct", ":!ctest<CR>", desc = "CTest" },
	{ "<leader>cb", ":!cmr<CR>", desc = "Build with cmr" }, -- cmr: my own build alias, not a typo

	-- MATLAB, headless so it doesn't try to open a GUI over SSH
	{ "<leader>rm", ":w<CR>:!matlab -nojvm -nosplash -nodesktop -r \"run('%:p')\"<CR>", desc = "Run MATLAB file" },

	-- c_formatter_42 rewrites the file on disk, :edit! throws away the stale buffer
	{ "<leader>cf", ":!c_formatter_42 %<CR>:edit!<CR>", desc = "c_formatter_42 (file)" },
}
