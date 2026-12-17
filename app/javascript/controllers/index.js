// Import and register all your controllers from the importmap via controllers/**/*_controller
import { application } from "controllers/application"
import { eagerLoadControllersFrom } from "@hotwired/stimulus-loading"
import { Dropdown, Tabs, Popover } from "tailwindcss-stimulus-components"

eagerLoadControllersFrom("controllers", application)

application.register("dropdown", Dropdown)
application.register("tabs", Tabs)
application.register("popover", Popover)
