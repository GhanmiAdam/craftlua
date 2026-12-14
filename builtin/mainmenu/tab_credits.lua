--Minetest
--Copyright (C) 2013 sapier
--
--This program is free software; you can redistribute it and/or modify
--it under the terms of the GNU Lesser General Public License as published by
--the Free Software Foundation; either version 2.1 of the License, or
--(at your option) any later version.
--
--This program is distributed in the hope that it will be useful,
--but WITHOUT ANY WARRANTY; without even the implied warranty of
--MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
--GNU Lesser General Public License for more details.
--
--You should have received a copy of the GNU Lesser General Public License along
--with this program; if not, write to the Free Software Foundation, Inc.,
--51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.

--------------------------------------------------------------------------------

tab_credits = {
	name = "credits",
	caption = fgettext("Credits"),
	cbf_formspec = function (tabview, name, tabdata)
			return "label[0.1,0.1;CraftLua " .. core.get_version() .. "]" ..
				"label[0.5,1.35;http://github.com/GhanmiAdam/craftlua]" ..
				"tablecolumns[color;text]" ..
				"tableoptions[background=#00000000;highlight=#00000000;border=false]" ..
				"table[0.5,2.0;11,2.0;list_credits;,Remake by adam ghanmi,,Made by AI" ..
				";1]"
			end
	}
