--!strict

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local TextService = game:GetService("TextService")

export type Signal = () -> ()

export type Element = {
	Title: string,
	Root: Frame,
	SetTitle: (self: Element, title: string) -> (),
	SetDescription: (self: Element, description: string) -> (),
	SetVisible: (self: Element, visible: boolean) -> (),
	SetDisabled: (self: Element, disabled: boolean) -> (),
	Highlight: (self: Element) -> (),
	Destroy: (self: Element) -> (),
}

export type ValueElement<T> = Element & {
	Value: T,
	Get: (self: any) -> T,
	Set: (self: any, value: T, silent: boolean?) -> (),
	OnChanged: (self: any, callback: (T) -> ()) -> Signal,
}

export type MenuItem = {
	Title: string,
	Icon: string?,
	Danger: boolean?,
	Divider: boolean?,
	Callback: (() -> ())?,
}

export type BaseOptions = {
	Title: string?,
	Description: string?,
	Tooltip: string?,
	Flag: string?,
	Disabled: boolean?,
	Visible: boolean?,
	Menu: { MenuItem }?,
}

export type LabelOptions = BaseOptions & { Text: string, Muted: boolean?, Icon: string? }
export type ParagraphOptions = BaseOptions & { Text: string }
export type ButtonOptions = BaseOptions & {
	Icon: string?,
	Variant: ("Default" | "Primary" | "Danger" | "Ghost")?,
	Confirm: boolean?,
	ConfirmText: string?,
	Callback: (() -> ())?,
}
export type ToggleOptions = BaseOptions & { Default: boolean?, Callback: ((boolean) -> ())? }
export type RadioOptions = BaseOptions & { Options: { string }, Default: string?, Callback: ((string) -> ())? }
export type SliderOptions = BaseOptions & {
	Min: number?,
	Max: number?,
	Step: number?,
	Default: number?,
	Suffix: string?,
	Format: ((number) -> string)?,
	Callback: ((number) -> ())?,
}
export type RangeOptions = BaseOptions & {
	Min: number?,
	Max: number?,
	Step: number?,
	Default: { number }?,
	Suffix: string?,
	Format: ((number) -> string)?,
	Callback: (({ number }) -> ())?,
}
export type StepperOptions = BaseOptions & {
	Min: number?,
	Max: number?,
	Step: number?,
	Default: number?,
	Callback: ((number) -> ())?,
}
export type TextboxOptions = BaseOptions & {
	Default: string?,
	Placeholder: string?,
	Numeric: boolean?,
	MaxLength: number?,
	Multiline: boolean?,
	Lines: number?,
	Wide: boolean?,
	Width: number?,
	ClearOnFocus: boolean?,
	Live: boolean?,
	Callback: ((string) -> ())?,
	OnEnter: ((string) -> ())?,
}
export type DropdownItem = string | { Label: string, Value: any, Icon: string? }
export type DropdownOptions = BaseOptions & {
	Options: { DropdownItem },
	Default: any,
	Multi: boolean?,
	Search: boolean?,
	Placeholder: string?,
	AllowNone: boolean?,
	Wide: boolean?,
	Width: number?,
	MaxVisible: number?,
	Callback: ((any) -> ())?,
}
export type KeybindOptions = BaseOptions & {
	Default: EnumItem?,
	Mode: ("Press" | "Toggle" | "Hold")?,
	Callback: ((boolean) -> ())?,
	OnRebind: ((EnumItem?) -> ())?,
}
export type ColorOptions = BaseOptions & { Default: Color3?, Callback: ((Color3) -> ())? }
export type BadgeItem = { Text: string, Color: string? }
export type BadgesOptions = BaseOptions & { Badges: { BadgeItem } }
export type ProgressOptions = BaseOptions & { Default: number?, Format: ((number) -> string)? }
export type TableOptions = BaseOptions & {
	Columns: { string | { Title: string, Weight: number? } },
	Rows: { { any } }?,
	MaxVisible: number?,
	OnRowClick: (({ any }, number) -> ())?,
}
export type ChartPoint = number | { Label: string?, Value: number }
export type ChartOptions = BaseOptions & {
	Type: ("Bar" | "Line")?,
	Data: { ChartPoint }?,
	Height: number?,
	Format: ((number) -> string)?,
}
export type BoardCard = { Title: string, Tags: { BadgeItem }? }
export type BoardOptions = BaseOptions & {
	Columns: { { Title: string, Cards: { BoardCard }? } },
	Height: number?,
	OnCardClick: ((BoardCard, string) -> ())?,
}
export type StatOptions = {
	Title: string,
	Value: number | string,
	Change: number?,
	Caption: string?,
	Icon: string?,
	Format: ((number) -> string)?,
	Tooltip: string?,
}
export type Stat = {
	Set: (self: Stat, value: number | string, change: number?) -> (),
	SetCaption: (self: Stat, caption: string) -> (),
	Value: number | string,
}

export type Container = {
	AddLabel: (self: any, options: string | LabelOptions) -> Element & { SetText: (self: any, text: string) -> () },
	AddParagraph: (self: any, options: ParagraphOptions) -> Element & { SetText: (self: any, text: string) -> () },
	AddDivider: (self: any, text: string?) -> Element,
	AddButton: (self: any, options: ButtonOptions) -> Element & { SetLoading: (self: any, loading: boolean) -> (), Press: (self: any) -> () },
	AddButtonRow: (self: any, buttons: { ButtonOptions }) -> Element,
	AddToggle: (self: any, options: ToggleOptions) -> ValueElement<boolean>,
	AddCheckbox: (self: any, options: ToggleOptions) -> ValueElement<boolean>,
	AddRadio: (self: any, options: RadioOptions) -> ValueElement<string>,
	AddSegmented: (self: any, options: RadioOptions) -> ValueElement<string>,
	AddSlider: (self: any, options: SliderOptions) -> ValueElement<number>,
	AddRangeSlider: (self: any, options: RangeOptions) -> ValueElement<{ number }>,
	AddStepper: (self: any, options: StepperOptions) -> ValueElement<number>,
	AddTextbox: (self: any, options: TextboxOptions) -> ValueElement<string> & { Focus: (self: any) -> () },
	AddDropdown: (self: any, options: DropdownOptions) -> ValueElement<any> & { SetOptions: (self: any, options: { DropdownItem }) -> (), Open: (self: any) -> () },
	AddKeybind: (self: any, options: KeybindOptions) -> ValueElement<EnumItem?> & { Active: boolean },
	AddColorPicker: (self: any, options: ColorOptions) -> ValueElement<Color3>,
	AddBadges: (self: any, options: BadgesOptions) -> Element & { SetBadges: (self: any, badges: { BadgeItem }) -> () },
	AddProgress: (self: any, options: ProgressOptions) -> ValueElement<number>,
	AddTable: (self: any, options: TableOptions) -> Element & { SetRows: (self: any, rows: { { any } }) -> (), AddRow: (self: any, row: { any }) -> () },
	AddChart: (self: any, options: ChartOptions) -> Element & { Set: (self: any, data: { ChartPoint }) -> (), Push: (self: any, point: ChartPoint, limit: number?) -> () },
	AddBoard: (self: any, options: BoardOptions) -> Element & { AddCard: (self: any, column: string, card: BoardCard) -> (), MoveCard: (self: any, card: BoardCard, column: string) -> (), RemoveCard: (self: any, card: BoardCard) -> () },
	AddCode: (self: any, options: { Text: string }) -> Element & { SetText: (self: any, text: string) -> () },
	AddImage: (self: any, options: { Image: string, Height: number?, Fit: boolean? }) -> Element & { SetImage: (self: any, image: string) -> () },
	AddUser: (self: any, options: { UserId: number, Title: string?, Description: string?, Badge: BadgeItem? }) -> Element,
	AddAccordion: (self: any, options: { Title: string, Icon: string?, Open: boolean? }) -> Accordion,
}
export type Accordion = Container & Element & { SetOpen: (self: any, open: boolean) -> () }
export type Section = Container & {
	SetTitle: (self: any, title: string) -> (),
	SetVisible: (self: any, visible: boolean) -> (),
	SetOpen: (self: any, open: boolean) -> (),
	Destroy: (self: any) -> (),
}
export type SectionOptions = {
	Title: string?,
	Description: string?,
	Side: ("Left" | "Right" | "Full")?,
	Badge: string?,
	Collapsible: boolean?,
	Open: boolean?,
}
export type Page = {
	AddSection: (self: any, options: (string | SectionOptions)?) -> Section,
	AddStats: (self: any, stats: { StatOptions }) -> { Stat },
	AddConfigSection: (self: any, options: (string | SectionOptions)?) -> Section,
	AddWelcome: (self: any, options: WelcomeOptions?) -> { SetTitle: (self: any, title: string) -> (), SetDescription: (self: any, description: string) -> () },
	Select: (self: any) -> (),
}
export type Tab = Page & {
	AddPage: (self: any, name: string) -> Page,
	SetBadge: (self: any, text: string?) -> (),
}
export type Storage = {
	Read: (path: string) -> string?,
	Write: (path: string, contents: string) -> (),
	Delete: ((path: string) -> ())?,
	List: ((folder: string) -> { string })?,
	MakeFolder: ((folder: string) -> ())?,
}
export type IntroOptions = {
	Title: string?,
	Subtitle: string?,
	Messages: { string }?,
	Icon: string?,
	Duration: number?,
	Style: ("Expand" | "Fade")?,
	Loading: ("Realistic" | "Smooth")?,
	Progress: boolean?,
	Accent: Color3?,
	Background: Color3?,
	LogoColor: Color3?,
	LogoIconColor: Color3?,
	Dim: number?,
	Sound: string?,
	Volume: number?,
	Skippable: boolean?,
	OnFinished: (() -> ())?,
}
export type KeyOptions = {
	Check: (key: string) -> (boolean, string?),
	Subtitle: string?,
	Placeholder: string?,
	ButtonText: string?,
	Link: string?,
	OnSuccess: ((key: string) -> ())?,
}
export type WelcomeOptions = {
	Title: string?,
	Description: string?,
	Duration: number?,
}
export type WindowOptions = {
	Title: string,
	Subtitle: string?,
	Icon: string?,
	Size: Vector2?,
	MinSize: Vector2?,
	ToggleKey: Enum.KeyCode?,
	Search: boolean?,
	ShowUser: boolean?,
	UnlockMouse: boolean?,
	Intro: (boolean | IntroOptions)?,
	Key: KeyOptions?,
	Welcome: (boolean | WelcomeOptions)?,
	Storage: Storage?,
	Folder: string?,
	AutoSave: boolean?,
	Accent: Color3?,
	Theme: (string | { [string]: Color3 })?,
	Parent: Instance?,
	OnClose: (() -> ())?,
}
export type DialogButton = { Title: string, Variant: ("Default" | "Primary" | "Danger" | "Ghost")?, Callback: (() -> ())? }
export type DialogOptions = { Title: string, Description: string?, Icon: string?, Buttons: { DialogButton }? }
export type NotifyOptions = {
	Title: string,
	Description: string?,
	Type: ("Info" | "Success" | "Warning" | "Error")?,
	Icon: string?,
	Duration: number?,
	Action: { Title: string, Callback: () -> () }?,
}
export type Window = {
	Flags: { [string]: any },
	AddTab: (self: any, options: string | { Title: string, Icon: string? }) -> Tab,
	AddGroup: (self: any, title: string) -> (),
	Dialog: (self: any, options: DialogOptions) -> { Close: (self: any) -> () },
	SetTitle: (self: any, title: string) -> (),
	SetVisible: (self: any, visible: boolean) -> (),
	Toggle: (self: any) -> (),
	PlayIntro: (self: any, options: IntroOptions?) -> (),
	WaitForKey: (self: any) -> boolean,
	IsVisible: (self: any) -> boolean,
	SetToggleKey: (self: any, key: Enum.KeyCode) -> (),
	SetSidebarCollapsed: (self: any, collapsed: boolean) -> (),
	GetConfig: (self: any) -> { [string]: any },
	LoadConfig: (self: any, config: { [string]: any }, silent: boolean?) -> { string },
	CanSave: (self: any) -> boolean,
	Save: (self: any, name: string?) -> (boolean, string?),
	Load: (self: any, name: string?, silent: boolean?) -> (boolean, string?),
	ListConfigs: (self: any) -> { string },
	DeleteConfig: (self: any, name: string) -> (boolean, string?),
	SetAutoSave: (self: any, enabled: boolean) -> (),
	Export: (self: any) -> string,
	Import: (self: any, json: string, silent: boolean?) -> (boolean, string?),
	Destroy: (self: any) -> (),
}
export type Library = {
	Version: string,
	CreateWindow: (self: any, options: WindowOptions) -> Window,
	Notify: (self: any, options: NotifyOptions) -> { Close: (self: any) -> () },
	SetNotifyCorner: (self: any, corner: "Top left" | "Top right" | "Bottom left" | "Bottom right") -> (),
	ContextMenu: (self: any, items: { MenuItem }, position: Vector2?) -> (),
	SetTheme: (self: any, theme: string | { [string]: Color3 }) -> (),
	SetAccent: (self: any, color: Color3) -> (),
	AddIcon: (self: any, name: string, image: string, offset: Vector2?, size: Vector2?) -> (),
	GetIcons: (self: any) -> { string },
	Destroy: (self: any) -> (),
}

local FONT = "rbxassetid://12187365364"
local MONO = "rbxasset://fonts/families/RobotoMono.json"
local REGULAR = Enum.FontWeight.Regular
local MEDIUM = Enum.FontWeight.Medium
local SEMIBOLD = Enum.FontWeight.SemiBold
local BOLD = Enum.FontWeight.Bold

local hex = Color3.fromHex
local px = UDim2.fromOffset
local AUTO_Y = Enum.AutomaticSize.Y
local AUTO_X = Enum.AutomaticSize.X
local NO_TRUNCATE = Enum.TextTruncate.None
local CENTER = Enum.TextXAlignment.Center
local HORIZONTAL = Enum.FillDirection.Horizontal
local MIDDLE = Enum.VerticalAlignment.Center
local SCROLL_Y = Enum.ScrollingDirection.Y

local Themes: { [string]: { [string]: Color3 } } = {
	Dark = {
		Rail = hex("18181b"),
		Background = hex("27272a"),
		Card = hex("2f2f32"),
		CardBorder = hex("3c3c3f"),
		Control = hex("3c3c3f"),
		ControlHover = hex("47474b"),
		ControlBorder = hex("505052"),
		Popup = hex("323235"),
		PopupBorder = hex("4a4a4d"),
		Selected = hex("4a4a4e"),
		NavSelected = hex("28282b"),
		NavHover = hex("202023"),
		SearchField = hex("232326"),
		Track = hex("4b4b4f"),
		Divider = hex("3a3a3e"),
		Text = hex("ffffff"),
		TextSoft = hex("d0d0d1"),
		TextMuted = hex("a0a0a5"),
		TextFaint = hex("818183"),
		Inverse = hex("ffffff"),
		InverseText = hex("18181b"),
		Accent = hex("2574ff"),
		AccentText = hex("ffffff"),
		Success = hex("05df72"),
		Warning = hex("ffc53d"),
		Danger = hex("ff5a61"),
		DangerFill = hex("7e3f42"),
		DangerText = hex("ffc9c9"),
	},
	Midnight = {
		Rail = hex("09090b"),
		Background = hex("111113"),
		Card = hex("18181b"),
		CardBorder = hex("27272a"),
		Control = hex("27272a"),
		ControlHover = hex("323236"),
		ControlBorder = hex("3a3a3e"),
		Popup = hex("1c1c1f"),
		PopupBorder = hex("36363a"),
		Selected = hex("35353a"),
		NavSelected = hex("1c1c1f"),
		NavHover = hex("141416"),
		SearchField = hex("151517"),
		Track = hex("38383d"),
		Divider = hex("262629"),
	},
}
for name, value in Themes.Dark do
	if Themes.Midnight[name] == nil then
		Themes.Midnight[name] = value
	end
end

local BadgeColors: { [string]: { Color3 } } = {
	Red = { hex("7e3f42"), hex("ffc9c9") },
	Blue = { hex("375881"), hex("bedbff") },
	Yellow = { hex("7c6719"), hex("fff085") },
	Green = { hex("197047"), hex("b9f8cf") },
	Purple = { hex("5b4580"), hex("e9d4ff") },
	Orange = { hex("80502c"), hex("ffd6a8") },
	Gray = { hex("46464a"), hex("d0d0d1") },
}

local Icons: { [string]: { number } } = {}
for name, sheet, x, y in string.gmatch("atom=12629,404,918 search=13699,918,857 settings=13777,771,257 bell=12819,820,257 chevron-down=12819,196,918 chevron-up=12819,710,918 chevrons-up-down=12819,918,759 chevron-right=12819,869,759 chevron-left=12819,404,967 home=13509,820,147 layout-grid=13509,918,404 users=13869,967,98 user=13869,661,869 palette=13613,453,918 sliders-horizontal=13777,820,355 keyboard=13509,453,820 sparkles=13777,918,49 minus=13613,771,196 x=13869,869,906 check=12819,710,869 panel-left=13613,967,453 ellipsis=13353,771,49 upload=13869,612,869 download=13044,820,906 bar-chart-3=12629,918,759 line-chart=13509,196,918 mouse-pointer-click=13613,771,710 layers=13509,98,967 plus=13699,257,918 copy=13044,918,612 trending-up=13869,514,918 trending-down=13869,563,869 info=13509,612,869 circle-check=12819,869,955 circle-alert=12819,918,808 triangle-alert=13869,967,0 circle-x=13044,820,306 loader-circle=13509,771,906 eye=13353,771,563 eye-off=13353,820,514 lock=13509,918,857 unlock=13869,771,710 shield=13777,869,0 star=13777,967,147 heart=13509,661,771 zap=13869,918,906 flame=13353,967,306 swords=13777,967,759 target=13869,514,771 crosshair=13044,453,869 map=13613,306,771 map-pin=13613,820,257 globe=13509,771,563 folder=13353,404,967 file=13353,820,661 file-text=13353,869,355 save=13699,918,453 trash-2=13869,257,918 pencil=13699,820,257 refresh-cw=13699,404,869 play=13699,918,257 pause=13699,0,771 square=13777,869,710 volume-2=13869,771,808 music=13613,967,563 image=13509,306,918 camera=12819,967,563 calendar=12819,355,918 clock=13044,771,661 gift=13353,820,955 shopping-cart=13777,869,257 coins=13044,869,612 trophy=13869,820,147 crown=13044,404,918 gamepad-2=13353,710,967 rocket=13699,918,147 wand-sparkles=13869,453,918 package=13613,918,196 tag=13777,967,906 link=13509,918,453 external-link=13353,257,820 filter=13353,612,869 list=13509,869,808 table=13777,820,955 code=13044,355,869 terminal=13869,820,257 bug=12819,257,967 wrench=13869,820,906 database=13044,710,869 cloud=13044,918,306 sun=13777,967,453 moon=13613,306,918 power=13699,820,147 log-out=13509,820,955 message-square=13613,355,820 help-circle=13509,563,869 grip=13509,869,257 arrow-right=12629,453,820 arrow-left=12629,98,918 arrow-up=12629,967,355 arrow-down=12629,967,49 move-diagonal-2=13613,967,49 activity=12629,514,771 gauge=13353,771,955", "([%w%-]+)=(%d+),(%d+),(%d+)") do
	Icons[name] = { 16898600000 + (tonumber(sheet) :: number), tonumber(x) :: number, tonumber(y) :: number }
end
local CustomIcons: { [string]: { Image: string, Offset: Vector2, Size: Vector2 } } = {}

local theme: { [string]: Color3 } = table.clone(Themes.Dark)
local bindings: { [Instance]: { [string]: string } } = {}

type Spring = {
	object: any,
	property: string,
	pos: { number },
	vel: { number },
	goal: { number },
	speed: number,
	damping: number,
	kind: string,
	done: (() -> ())?,
	dead: boolean,
}

local springs: { Spring } = {}
local springIndex: { [any]: { [string]: Spring } } = {}
local springConnection: RBXScriptConnection? = nil

local function round(value: number): number
	return math.floor(value + 0.5)
end

local function unpackValue(value: any): ({ number }, string)
	local kind = typeof(value)
	if kind == "number" then
		return { value }, kind
	elseif kind == "Color3" then
		return { value.R, value.G, value.B }, kind
	elseif kind == "UDim2" then
		return { value.X.Scale, value.X.Offset, value.Y.Scale, value.Y.Offset }, kind
	elseif kind == "Vector2" then
		return { value.X, value.Y }, kind
	end
	error("Cannot animate a value of type " .. kind)
end

local function packValue(v: { number }, kind: string): any
	if kind == "number" then
		return v[1]
	elseif kind == "Color3" then
		return Color3.new(math.clamp(v[1], 0, 1), math.clamp(v[2], 0, 1), math.clamp(v[3], 0, 1))
	elseif kind == "UDim2" then
		return UDim2.new(v[1], round(v[2]), v[3], round(v[4]))
	end
	return Vector2.new(v[1], v[2])
end

local function applySpring(spring: Spring)
	local value = packValue(spring.pos, spring.kind)
	if type(spring.object) == "table" then
		spring.object.Apply(value)
	else
		spring.object[spring.property] = value
	end
end

local function removeSpring(spring: Spring)
	spring.dead = true
	local group = springIndex[spring.object]
	if group and group[spring.property] == spring then
		group[spring.property] = nil
		if next(group) == nil then
			springIndex[spring.object] = nil
		end
	end
end

local function stepSprings(delta: number)
	local dt = math.min(delta, 1 / 20)
	local count = #springs
	for index = 1, count do
		local spring = springs[index]
		if spring.dead then
			continue
		end
		local f, d = spring.speed, spring.damping
		local settled = true
		local precision = if spring.kind == "UDim2" or spring.kind == "Vector2" then 0.05 else 0.0005
		for i, goal in spring.goal do
			local offset, velocity = spring.pos[i] - goal, spring.vel[i]
			local decay = math.exp(-d * f * dt)
			if d >= 1 then
				local c2 = velocity + offset * f
				local at = offset + c2 * dt
				spring.pos[i] = goal + at * decay
				spring.vel[i] = (c2 - f * at) * decay
			else
				local c = math.sqrt(1 - d * d)
				local cosine, sine = math.cos(f * c * dt), math.sin(f * c * dt)
				spring.pos[i] = goal + decay * (offset * cosine + ((velocity + d * f * offset) / (f * c)) * sine)
				spring.vel[i] = decay * (velocity * cosine - ((d * velocity + f * offset) / c) * sine)
			end
			local limit = if spring.kind == "UDim2" and i % 2 == 1 then 0.0005 else precision
			if math.abs(spring.pos[i] - goal) > limit or math.abs(spring.vel[i]) > limit * 20 then
				settled = false
			end
		end
		if settled then
			spring.pos = table.clone(spring.goal)
			removeSpring(spring)
			applySpring(spring)
			if spring.done then
				spring.done()
			end
		else
			applySpring(spring)
		end
	end
	for index = #springs, 1, -1 do
		if springs[index].dead then
			springs[index] = springs[#springs]
			springs[#springs] = nil
		end
	end
	if #springs == 0 and springConnection then
		springConnection:Disconnect()
		springConnection = nil
	end
end

local function stopMotion(object: any, property: string)
	local group = springIndex[object]
	local spring = group and group[property]
	if spring then
		removeSpring(spring)
	end
end

local function motion(object: any, property: string, target: any, speed: number?, damping: number?, done: (() -> ())?)
	local goal, kind = unpackValue(target)
	if GuiService.ReducedMotionEnabled then
		stopMotion(object, property)
		if type(object) == "table" then
			object.Apply(target)
		else
			object[property] = target
		end
		if done then
			done()
		end
		return
	end
	local group = springIndex[object]
	if not group then
		group = {}
		springIndex[object] = group
	end
	local spring = group[property]
	if spring then
		spring.goal = goal
		spring.speed = speed or spring.speed
		spring.damping = damping or spring.damping
		spring.done = done
		return
	end
	local current = if type(object) == "table" then object.Value else object[property]
	local pos = unpackValue(current)
	local new: Spring = {
		object = object,
		property = property,
		pos = pos,
		vel = table.create(#pos, 0),
		goal = goal,
		speed = speed or 28,
		damping = damping or 1,
		kind = kind,
		done = done,
		dead = false,
	}
	group[property] = new
	table.insert(springs, new)
	if not springConnection then
		springConnection = RunService.RenderStepped:Connect(stepSprings)
	end
end

type Animated = { Value: any, Goal: any, Apply: (any) -> (), To: (any, (() -> ())?) -> (), Snap: (any) -> () }

local function animated(initial: any, apply: (any) -> (), speed: number?, damping: number?): Animated
	local self = {} :: Animated
	self.Value = initial
	self.Goal = initial
	self.Apply = function(value)
		self.Value = value
		apply(value)
	end
	self.To = function(target, done)
		self.Goal = target
		motion(self, "Value", target, speed, damping, done)
	end
	self.Snap = function(target)
		self.Goal = target
		stopMotion(self, "Value")
		self.Apply(target)
	end
	return self
end

local function bind(instance: Instance, property: string, token: string)
	local entry = bindings[instance]
	if not entry then
		entry = {}
		bindings[instance] = entry
		instance.Destroying:Once(function()
			bindings[instance] = nil
			local group = springIndex[instance]
			if group then
				for _, spring in table.clone(group) do
					removeSpring(spring)
				end
			end
		end)
	end
	entry[property] = token
end

local function paint(instance: Instance, property: string, token: string, instant: boolean?)
	bind(instance, property, token)
	if instant then
		stopMotion(instance, property)
		;(instance :: any)[property] = theme[token]
	else
		motion(instance, property, theme[token], 26)
	end
end

local function refreshTheme()
	for instance, entry in bindings do
		for property, token in entry do
			motion(instance, property, theme[token], 16)
		end
	end
end

local function create(class: string, props: { [string]: any }, parent: Instance?): any
	local instance = Instance.new(class :: any) :: any
	if instance:IsA("GuiObject") then
		instance.BorderSizePixel = 0
		if props.BackgroundColor3 == nil then
			instance.BackgroundTransparency = 1
		end
		if instance:IsA("GuiButton") then
			instance.AutoButtonColor = false
		end
		if class == "TextButton" then
			instance.Text = ""
		end
	end
	for property, value in props do
		if type(value) == "string" and theme[value] and string.find(property, "Color") then
			bind(instance, property, value)
			instance[property] = theme[value]
		else
			instance[property] = value
		end
	end
	if parent then
		instance.Parent = parent
	end
	return instance
end

local function corner(parent: Instance, radius: number): UICorner
	return create("UICorner", { CornerRadius = UDim.new(0, radius) }, parent)
end

local function stroke(parent: Instance, token: string, transparency: number?): UIStroke
	return create("UIStroke", {
		Color = token,
		Thickness = 1,
		Transparency = transparency or 0,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		BorderStrokePosition = Enum.BorderStrokePosition.Inner,
	}, parent)
end

local function padding(parent: Instance, left: number, top: number, right: number, bottom: number)
	create("UIPadding", {
		PaddingLeft = UDim.new(0, left),
		PaddingTop = UDim.new(0, top),
		PaddingRight = UDim.new(0, right),
		PaddingBottom = UDim.new(0, bottom),
	}, parent)
end

local function list(parent: Instance, gap: number, props: { [string]: any }?): UIListLayout
	local layout = create("UIListLayout", {
		Padding = UDim.new(0, gap),
		SortOrder = Enum.SortOrder.LayoutOrder,
	})
	if props then
		for property, value in props do
			layout[property] = value
		end
	end
	layout.Parent = parent
	return layout
end

local function text(parent: Instance?, value: string, size: number, weight: Enum.FontWeight, token: string, props: { [string]: any }?): TextLabel
	local label = create("TextLabel", {
		Text = value,
		TextSize = size,
		FontFace = Font.new(FONT, weight),
		TextColor3 = token,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
	})
	if props then
		for property, propertyValue in props do
			label[property] = propertyValue
		end
	end
	label.Parent = parent
	return label
end

local function setIcon(image: ImageLabel, name: string)
	local custom = CustomIcons[name]
	local data = Icons[name]
	if custom then
		image.Image = custom.Image
		image.ImageRectOffset = custom.Offset
		image.ImageRectSize = custom.Size
	elseif data then
		image.Image = "rbxassetid://" .. data[1]
		image.ImageRectOffset = Vector2.new(data[2], data[3])
		image.ImageRectSize = Vector2.new(48, 48)
	else
		image.Image = if string.find(name, "://", 1, true) then name elseif tonumber(name) then "rbxassetid://" .. name else ""
		image.ImageRectOffset = Vector2.zero
		image.ImageRectSize = Vector2.zero
	end
end

local function icon(parent: Instance?, name: string, size: number, token: string, props: { [string]: any }?): ImageLabel
	local image = create("ImageLabel", { Size = px(size, size), ImageColor3 = token, ScaleType = Enum.ScaleType.Fit })
	setIcon(image, name)
	if props then
		for property, value in props do
			image[property] = value
		end
	end
	image.Parent = parent
	return image
end

local function run(callback: any, ...: any)
	if callback then
		task.spawn(callback, ...)
	end
end

local function contrast(color: Color3): Color3
	local luminance = 0.299 * color.R + 0.587 * color.G + 0.114 * color.B
	return if luminance > 0.62 then hex("18181b") else hex("ffffff")
end

local function measure(value: string, size: number, weight: Enum.FontWeight): number
	local params = Instance.new("GetTextBoundsParams")
	params.Text = value
	params.Size = size
	params.Font = Font.new(FONT, weight)
	params.Width = 4000
	local ok, bounds = pcall(TextService.GetTextBoundsAsync, TextService, params)
	params:Destroy()
	return if ok then math.ceil(bounds.X) else math.ceil(#value * size * 0.56)
end

local function hoverable(button: GuiObject, changed: (hovered: boolean, pressed: boolean) -> ())
	local hovered, pressed = false, false
	button.MouseEnter:Connect(function()
		hovered = UserInputService.PreferredInput ~= Enum.PreferredInput.Touch
		changed(hovered, pressed)
	end)
	button.MouseLeave:Connect(function()
		hovered, pressed = false, false
		changed(false, false)
	end)
	button.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			pressed = true
			changed(hovered, true)
		end
	end)
	button.InputEnded:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			pressed = false
			changed(hovered, false)
		end
	end)
end

local function draggable(target: GuiObject, began: (Vector2) -> boolean?, moved: (Vector2) -> (), ended: (() -> ())?)
	target.InputBegan:Connect(function(input)
		local isMouse = input.UserInputType == Enum.UserInputType.MouseButton1
		if not isMouse and input.UserInputType ~= Enum.UserInputType.Touch then
			return
		end
		if began(Vector2.new(input.Position.X, input.Position.Y)) == false then
			return
		end
		local scroll = target:FindFirstAncestorWhichIsA("ScrollingFrame")
		local wasScrolling = scroll and scroll.ScrollingEnabled
		if scroll then
			scroll.ScrollingEnabled = false
		end
		local connections: { RBXScriptConnection } = {}
		local function finish()
			for _, connection in connections do
				connection:Disconnect()
			end
			table.clear(connections)
			if scroll and wasScrolling then
				scroll.ScrollingEnabled = true
			end
			if ended then
				ended()
			end
		end
		table.insert(connections, UserInputService.InputChanged:Connect(function(change)
			if change == input or (isMouse and change.UserInputType == Enum.UserInputType.MouseMovement) then
				moved(Vector2.new(change.Position.X, change.Position.Y))
			end
		end))
		table.insert(connections, UserInputService.InputEnded:Connect(function(change)
			if change == input or (isMouse and change.UserInputType == Enum.UserInputType.MouseButton1) then
				finish()
			end
		end))
		table.insert(connections, UserInputService.WindowFocusReleased:Connect(finish))
		table.insert(connections, target.Destroying:Connect(finish))
	end)
end

type Presence = { Open: boolean, Slide: number, Show: () -> (), Hide: ((() -> ())?) -> (), Snap: (boolean) -> () }

local function presence(frame: GuiObject, host: Instance, slideX: number, slideY: number, speed: number?): Presence
	local self = {} :: Presence
	local layer: any = nil
	local hidden: (() -> ())? = nil
	self.Open = false
	self.Slide = 1
	frame.Visible = false

	local function move(parent: Instance)
		if frame.Parent == parent then
			return
		end
		local focused = UserInputService:GetFocusedTextBox()
		local restore = focused and focused:IsDescendantOf(frame)
		frame.Parent = parent
		if focused and restore then
			focused:CaptureFocus()
		end
	end

	local function release()
		if layer then
			move(host)
			layer:Destroy()
			layer = nil
		end
	end

	local value = animated(0, function(alpha: number)
		if layer then
			layer.GroupTransparency = 1 - alpha
			layer.Position = px(round(slideX * (1 - alpha) * self.Slide), round(slideY * (1 - alpha) * self.Slide))
		end
	end, speed or 26, 1)

	local function ensureLayer()
		if not layer then
			layer = create("CanvasGroup", {
				Size = UDim2.fromScale(1, 1),
				GroupTransparency = 1 - value.Value,
				ZIndex = frame.ZIndex,
			}, host)
			move(layer)
		end
	end

	self.Show = function()
		if self.Open then
			return
		end
		self.Open = true
		hidden = nil
		ensureLayer()
		value.Apply(value.Value)
		frame.Visible = true
		value.To(1, release)
	end
	self.Hide = function(done: (() -> ())?)
		if not self.Open then
			if done and not hidden and value.Value <= 0 then
				done()
			end
			return
		end
		self.Open = false
		hidden = done
		ensureLayer()
		value.To(0, function()
			frame.Visible = false
			release()
			local callback = hidden
			hidden = nil
			if callback then
				callback()
			end
		end)
	end
	self.Snap = function(open)
		self.Open = open
		hidden = nil
		value.Snap(if open then 1 else 0)
		frame.Visible = open
		release()
	end
	return self
end

type Collapse = { Open: boolean, Set: (boolean, boolean?) -> () }

local function collapse(wrap: Frame, body: GuiObject, open: boolean): Collapse
	local self = { Open = open } :: Collapse
	local value: Animated
	value = animated(if open then 1 else 0, function(alpha: number)
		if alpha >= 1 and self.Open then
			wrap.AutomaticSize = AUTO_Y
			wrap.Size = UDim2.new(1, 0, 0, 0)
			wrap.ClipsDescendants = false
			wrap.Visible = true
		elseif alpha <= 0 and not self.Open then
			wrap.Visible = false
			wrap.AutomaticSize = Enum.AutomaticSize.None
			wrap.Size = UDim2.new(1, 0, 0, 0)
			wrap.ClipsDescendants = true
		else
			wrap.AutomaticSize = Enum.AutomaticSize.None
			wrap.ClipsDescendants = true
			wrap.Visible = true
			wrap.Size = UDim2.new(1, 0, 0, round(body.AbsoluteSize.Y * math.clamp(alpha, 0, 1)))
		end
	end, 24, 1)
	self.Set = function(state, instant)
		if self.Open == state and value.Goal == (if state then 1 else 0) then
			return
		end
		self.Open = state
		if instant then
			value.Snap(if state then 1 else 0)
		else
			value.To(if state then 1 else 0)
		end
	end
	value.Snap(if open then 1 else 0)
	return self
end

type Layers = { Gui: ScreenGui, Windows: Frame, Toasts: Frame, Popups: Frame, Tips: Frame }

local layers: Layers? = nil
local preferredParent: Instance? = nil

local function getLayers(): Layers
	if layers and layers.Gui.Parent then
		return layers
	end
	local parent = preferredParent or Players.LocalPlayer:WaitForChild("PlayerGui")
	local gui = create("ScreenGui", {
		Name = "Argon",
		ResetOnSpawn = false,
		IgnoreGuiInset = true,
		DisplayOrder = 100,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	}, parent)
	local function layer(name: string, index: number): Frame
		return create("Frame", { Name = name, Size = UDim2.fromScale(1, 1), ZIndex = index }, gui)
	end
	layers = {
		Gui = gui,
		Windows = layer("Windows", 1),
		Toasts = layer("Toasts", 2),
		Popups = layer("Popups", 3),
		Tips = layer("Tips", 4),
	}
	return layers :: Layers
end

type Popover = { Frame: Frame, Close: () -> (), SetHeight: (number, boolean?) -> () }

local activePopover: Popover? = nil

local function closePopover()
	if activePopover then
		activePopover.Close()
	end
end

local function openPopover(anchor: GuiObject | Vector2, width: number, height: number, alignRight: boolean?, closed: (() -> ())?): Popover
	closePopover()
	local host = getLayers().Popups
	local catcher = create("TextButton", { Name = "Catcher", Size = UDim2.fromScale(1, 1), ZIndex = 1, Modal = true }, host)
	local frame = create("Frame", {
		Name = "Popover",
		BackgroundColor3 = "Popup",
		Size = px(width, height),
		ZIndex = 2,
		Active = true,
	}, host)
	corner(frame, 10)
	stroke(frame, "PopupBorder")
	local clip = create("Frame", { Name = "Clip", Size = UDim2.fromScale(1, 1), ClipsDescendants = true }, frame)

	local screen = host.AbsoluteSize
	local origin = host.AbsolutePosition
	local position, size
	if typeof(anchor) == "Vector2" then
		position, size = anchor - origin, Vector2.zero
	else
		position, size = anchor.AbsolutePosition - origin, anchor.AbsoluteSize
	end
	local x = if alignRight then position.X + size.X - width else position.X
	x = round(math.clamp(x, 8, math.max(8, screen.X - width - 8)))
	local gap = if typeof(anchor) == "Vector2" then 2 else 6
	local below = position.Y + size.Y + gap
	local above = below + height > screen.Y - 8 and position.Y - gap - height >= 8
	if not above then
		below = math.max(8, math.min(below, screen.Y - height - 8))
	end
	local bottom = round(position.Y - gap)

	local function place(current: number)
		frame.Size = px(width, round(current))
		frame.Position = px(x, if above then bottom - round(current) else round(below))
	end
	local heightValue = animated(height, place, 30, 1)
	place(height)

	local show = presence(frame, host, 0, if above then 6 else -6, 36)
	local self = {} :: Popover
	self.Frame = clip
	self.SetHeight = function(target, instant)
		if instant then
			heightValue.Snap(target)
		else
			heightValue.To(target)
		end
	end
	self.Close = function()
		if activePopover ~= self then
			return
		end
		activePopover = nil
		catcher:Destroy()
		if closed then
			closed()
		end
		show.Hide(function()
			frame:Destroy()
		end)
	end
	catcher.InputBegan:Connect(function(input)
		local topLeft = frame.AbsolutePosition
		local bottomRight = topLeft + frame.AbsoluteSize
		local at = input.Position
		if at.X >= topLeft.X and at.X <= bottomRight.X and at.Y >= topLeft.Y and at.Y <= bottomRight.Y then
			return
		end
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.Touch then
			self.Close()
		end
	end)
	activePopover = self
	show.Show()
	return self
end

local function openMenu(items: { MenuItem }, anchor: GuiObject | Vector2, alignRight: boolean?)
	local width, height = 168, 6
	for _, item in items do
		if item.Divider then
			height += 9
		else
			width = math.max(width, measure(item.Title, 14, MEDIUM) + (if item.Icon then 62 else 36))
			height += 34
		end
	end
	local popover = openPopover(anchor, width, height, alignRight)
	local y = 5
	for _, item in items do
		if item.Divider then
			create("Frame", { BackgroundColor3 = "PopupBorder", Position = px(0, y + 2), Size = UDim2.new(1, 0, 0, 1) }, popover.Frame)
			y += 9
			continue
		end
		local token = if item.Danger then "Danger" else "Text"
		local row = create("TextButton", {
			BackgroundColor3 = "Selected",
			BackgroundTransparency = 1,
			Position = px(5, y),
			Size = UDim2.new(1, -10, 0, 30),
		}, popover.Frame)
		corner(row, 6)
		if item.Icon then
			icon(row, item.Icon, 16, token, { Position = px(9, 7) })
		end
		text(row, item.Title, 14, MEDIUM, token, { Position = px(if item.Icon then 34 else 10, 0), Size = UDim2.new(1, if item.Icon then -40 else -20, 1, 0) })
		hoverable(row, function(hovered)
			motion(row, "BackgroundTransparency", if hovered then 0.2 else 1, 40)
		end)
		row.Activated:Connect(function()
			popover.Close()
			run(item.Callback)
		end)
		y += 34
	end
end

local tooltipToken = 0
local activeTooltip: (() -> ())? = nil

local function hideTooltip()
	tooltipToken += 1
	if activeTooltip then
		activeTooltip()
		activeTooltip = nil
	end
end

local function attachTooltip(target: GuiObject, getText: () -> string?)
	target.MouseEnter:Connect(function()
		hideTooltip()
		local message = getText()
		if not message or message == "" or UserInputService.PreferredInput == Enum.PreferredInput.Touch then
			return
		end
		local token = tooltipToken
		task.delay(0.45, function()
			if token ~= tooltipToken or activePopover or not target.Parent then
				return
			end
			local host = getLayers().Tips
			local width = math.min(measure(message, 12, MEDIUM), 220)
			if token ~= tooltipToken then
				return
			end
			local frame = create("Frame", { BackgroundColor3 = "Rail", AutomaticSize = AUTO_Y, Size = px(width + 22, 0) }, host)
			corner(frame, 6)
			stroke(frame, "PopupBorder")
			padding(frame, 10, 7, 10, 7)
			text(frame, message, 12, MEDIUM, "TextSoft", {
				AutomaticSize = AUTO_Y,
				Size = UDim2.new(1, 0, 0, 12),
				TextWrapped = true,
				TextTruncate = NO_TRUNCATE,
			})
			local show = presence(frame, host, 0, 4, 36)
			local function place()
				local at = target.AbsolutePosition - host.AbsolutePosition
				local mouse = UserInputService:GetMouseLocation()
				local x = math.clamp(mouse.X - (width + 22) / 2, 8, math.max(8, host.AbsoluteSize.X - width - 30))
				local y = at.Y - frame.AbsoluteSize.Y - 6
				if y < 8 then
					y = at.Y + target.AbsoluteSize.Y + 6
				end
				frame.Position = px(round(x), round(y))
			end
			show.Show()
			place()
			local connection = frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(place)
			activeTooltip = function()
				connection:Disconnect()
				show.Hide(function()
					frame:Destroy()
				end)
			end
		end)
	end)
	target.MouseLeave:Connect(hideTooltip)
	target.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			hideTooltip()
		end
	end)
end

local function badge(parent: Instance, value: string, colorName: string?, props: { [string]: any }?): Frame
	local colors = BadgeColors[colorName or "Gray"] or BadgeColors.Gray
	local frame = create("Frame", { BackgroundColor3 = colors[1], AutomaticSize = AUTO_X, Size = px(0, 20) })
	corner(frame, 5)
	padding(frame, 7, 0, 7, 0)
	local label = text(frame, value, 12, MEDIUM, "Text", { AutomaticSize = AUTO_X, Size = UDim2.new(0, 0, 1, 0), TextTruncate = NO_TRUNCATE })
	bindings[label].TextColor3 = nil
	label.TextColor3 = colors[2]
	if props then
		for property, propertyValue in props do
			(frame :: any)[property] = propertyValue
		end
	end
	frame.Parent = parent
	return frame
end

local CONFIRM_TIME = 3

local buttonStyles: { [string]: { [string]: string } } = {
	Default = { Fill = "Control", Hover = "ControlHover", Text = "Text", Border = "ControlBorder" },
	Primary = { Fill = "Accent", Hover = "Accent", Text = "AccentText" },
	Danger = { Fill = "DangerFill", Hover = "DangerFill", Text = "DangerText" },
	Ghost = { Fill = "ControlHover", Hover = "ControlHover", Text = "TextSoft" },
}

type ButtonHandle = { Button: TextButton, SetTitle: (string) -> (), SetLoading: (boolean) -> (), Loading: boolean, Press: () -> () }

local function makeButton(parent: Instance, options: any, props: { [string]: any }?): ButtonHandle
	local style = buttonStyles[options.Variant or "Default"] or buttonStyles.Default
	local ghost = options.Variant == "Ghost"
	local flat = options.Variant == "Primary" or options.Variant == "Danger"
	local button = create("TextButton", { BackgroundColor3 = style.Fill, BackgroundTransparency = if ghost then 1 else 0, Size = UDim2.new(1, 0, 0, 32) })
	corner(button, 8)
	if style.Border then
		stroke(button, style.Border)
	end
	local content = create("Frame", { Size = UDim2.fromScale(0, 1), AutomaticSize = AUTO_X, ZIndex = 2 }, button)
	list(content, 8, { FillDirection = HORIZONTAL, VerticalAlignment = MIDDLE })
	local contentY = 0
	local function center()
		content.Position = px(math.floor((button.AbsoluteSize.X - content.AbsoluteSize.X) / 2), contentY)
	end
	button:GetPropertyChangedSignal("AbsoluteSize"):Connect(center)
	content:GetPropertyChangedSignal("AbsoluteSize"):Connect(center)
	local glyph = icon(content, options.Icon or "loader-circle", 16, style.Text, { Visible = options.Icon ~= nil, LayoutOrder = 1 })
	local label = text(content, options.Title or "Button", 14, MEDIUM, style.Text, {
		AutomaticSize = AUTO_X,
		Size = px(0, 16),
		LayoutOrder = 2,
		TextTruncate = NO_TRUNCATE,
	})
	hoverable(button, function(hovered, pressed)
		if flat then
			motion(button, "BackgroundTransparency", if pressed then 0.3 elseif hovered then 0.14 else 0, 40)
		elseif ghost then
			motion(button, "BackgroundTransparency", if pressed then 0.2 elseif hovered then 0.5 else 1, 40)
		else
			paint(button, "BackgroundColor3", if pressed then "Track" elseif hovered then style.Hover else style.Fill)
		end
	end)
	if props then
		for property, value in props do
			button[property] = value
		end
	end
	local self = { Button = button, Loading = false } :: ButtonHandle
	local confirming = false
	local confirmToken = 0
	local setConfirming: (boolean) -> () = function() end
	if options.Confirm then
		local question = text(button, options.ConfirmText or "Click again to confirm", 14, MEDIUM, style.Text, {
			Position = px(0, 24),
			Size = UDim2.new(1, 0, 1, -24),
			TextXAlignment = CENTER,
			TextTruncate = NO_TRUNCATE,
			TextTransparency = 1,
			ZIndex = 2,
		})
		local timer = create("Frame", { BackgroundColor3 = if style.Fill == "DangerFill" then "Danger" else style.Text, BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, button)
		corner(timer, 8)
		local edge = create("UIGradient", {
			Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 0),
				NumberSequenceKeypoint.new(0.498, 0),
				NumberSequenceKeypoint.new(0.502, 1),
				NumberSequenceKeypoint.new(1, 1),
			}),
			Offset = Vector2.new(0.5, 0),
		}, timer)
		local countdown: Tween? = nil
		local roll = animated(0, function(value: number)
			contentY = round(-12 * value)
			center()
			local hidden = math.clamp(value * 1.7, 0, 1)
			label.TextTransparency = hidden
			glyph.ImageTransparency = hidden
			question.Position = px(0, 12 + math.min(12, round(12 * (1 - value))))
			question.TextTransparency = math.clamp((1 - value) * 1.7, 0, 1)
		end, 20, 0.9)
		setConfirming = function(value)
			confirming = value
			confirmToken += 1
			roll.To(if value then 1 else 0)
			motion(timer, "BackgroundTransparency", if value then 0.74 else 1, 18)
			if countdown then
				countdown:Cancel()
				countdown = nil
			end
			if value then
				local token = confirmToken
				edge.Offset = Vector2.new(0.5, 0)
				local tween = TweenService:Create(edge, TweenInfo.new(CONFIRM_TIME, Enum.EasingStyle.Linear), { Offset = Vector2.new(-0.5, 0) })
				countdown = tween
				tween:Play()
				task.delay(CONFIRM_TIME, function()
					if token == confirmToken and button.Parent then
						setConfirming(false)
					end
				end)
			end
		end
	end
	local spinner: RBXScriptConnection? = nil
	self.SetTitle = function(value)
		label.Text = value
	end
	self.SetLoading = function(loading)
		if self.Loading == loading then
			return
		end
		self.Loading = loading
		if spinner then
			spinner:Disconnect()
			spinner = nil
		end
		glyph.Rotation = 0
		glyph.Visible = loading or options.Icon ~= nil
		setIcon(glyph, if loading then "loader-circle" else options.Icon or "loader-circle")
		if loading then
			spinner = RunService.RenderStepped:Connect(function(delta)
				glyph.Rotation = (glyph.Rotation + delta * 420) % 360
			end)
		end
	end
	button.Destroying:Once(function()
		if spinner then
			spinner:Disconnect()
			spinner = nil
		end
	end)
	self.Press = function()
		if self.Loading then
			return
		end
		if options.Confirm and not confirming then
			setConfirming(true)
			return
		end
		if confirming then
			setConfirming(false)
		end
		run(options.Callback)
	end
	button.Activated:Connect(self.Press)
	button.Parent = parent
	return self
end

type Context = {
	Window: any,
	Page: any,
	Holder: Frame,
	Order: number,
	Section: any,
	Parent: any,
}

local Elements: { [string]: (Context, any) -> any } = {}

local function nextOrder(context: Context): number
	context.Order += 1
	return context.Order
end

local function requireOptions(kind: string, options: any, ...: string)
	if type(options) ~= "table" then
		error(`Add{kind} expects a table of options, got {typeof(options)}`, 4)
	end
	for _, field in { ... } do
		if options[field] == nil then
			error(`Add{kind} is missing the required option "{field}"`, 4)
		end
	end
end

local function baseElement(context: Context, kind: string, options: any): (any, Frame)
	local wrap = create("Frame", {
		Name = kind,
		LayoutOrder = nextOrder(context),
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = AUTO_Y,
	}, context.Holder)
	local body = create("Frame", { Name = "Body", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, wrap)
	padding(body, 0, 6, 0, 6)
	local fold = collapse(wrap, body, options.Visible ~= false)
	local self: any = { Title = options.Title or "", Root = wrap, Kind = kind, Context = context, Flagged = options.Flag ~= nil, Disabled = false, Destroyed = false }

	local cover: TextButton? = nil
	function self.SetDisabled(_: any, disabled: boolean)
		self.Disabled = disabled
		if disabled and not cover then
			cover = create("TextButton", {
				Name = "Cover",
				BackgroundColor3 = "Card",
				BackgroundTransparency = 1,
				Size = UDim2.fromScale(1, 1),
				ZIndex = 20,
			}, wrap)
		end
		if cover then
			cover.Visible = true
			motion(cover, "BackgroundTransparency", if disabled then 0.45 else 1, 26, 1, function()
				if cover and not self.Disabled then
					cover.Visible = false
				end
			end)
		end
	end
	function self.SetVisible(_: any, visible: boolean)
		fold.Set(visible)
	end
	function self.SetTitle(_: any, title: string)
		self.Title = title
		if self.TitleLabel then
			self.TitleLabel.Text = title
		end
	end
	function self.SetDescription(_: any, description: string)
		if self.DescriptionLabel then
			self.DescriptionLabel.Text = description
			self.DescriptionLabel.Visible = description ~= ""
		end
	end
	function self.Highlight(_: any)
		local flash = create("Frame", {
			BackgroundColor3 = "Accent",
			BackgroundTransparency = 0.7,
			Position = px(-8, 0),
			Size = UDim2.new(1, 16, 1, 0),
			ZIndex = 0,
		}, wrap)
		corner(flash, 8)
		task.delay(0.5, function()
			motion(flash, "BackgroundTransparency", 1, 5, 1, function()
				flash:Destroy()
			end)
		end)
	end
	function self.Destroy(_: any)
		if self.Destroyed then
			return
		end
		self.Destroyed = true
		if options.Flag and context.Window.Flags[options.Flag] == self then
			context.Window.Flags[options.Flag] = nil
		end
		context.Window.Unregister(self)
		local cleanup = self.Cleanup :: (() -> ())?
		if cleanup then
			cleanup()
		end
		wrap:Destroy()
	end

	if options.Tooltip then
		attachTooltip(body, function()
			return options.Tooltip
		end)
	end
	if options.Menu then
		local listener: RBXScriptConnection? = nil
		local function release()
			if listener then
				listener:Disconnect()
				listener = nil
			end
		end
		wrap.MouseEnter:Connect(function()
			release()
			listener = UserInputService.InputBegan:Connect(function(event)
				if event.UserInputType == Enum.UserInputType.MouseButton2 and not activePopover then
					hideTooltip()
					openMenu(options.Menu, Vector2.new(event.Position.X, event.Position.Y))
				end
			end)
		end)
		wrap.MouseLeave:Connect(release)
		wrap.Destroying:Once(release)
	end
	if options.Flag then
		context.Window.Flags[options.Flag] = self
	end
	if options.Title and options.Title ~= "" then
		context.Window.Register(self, context)
	end
	if options.Disabled then
		self:SetDisabled(true)
	end
	return self, body
end

local function titleBlock(self: any, parent: Instance, options: any, reserve: number): Frame
	local block = create("Frame", { Name = "Titles", Size = UDim2.new(1, -reserve, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 1 }, parent)
	list(block, 4)
	self.TitleLabel = text(block, options.Title or "", 14, MEDIUM, "Text", {
		Size = UDim2.new(1, 0, 0, 14),
		AutomaticSize = AUTO_Y,
		TextWrapped = true,
		TextTruncate = NO_TRUNCATE,
		LayoutOrder = 1,
	})
	self.DescriptionLabel = text(block, options.Description or "", 12, REGULAR, "TextMuted", {
		Size = UDim2.new(1, 0, 0, 12),
		AutomaticSize = AUTO_Y,
		TextWrapped = true,
		TextTruncate = NO_TRUNCATE,
		Visible = options.Description ~= nil and options.Description ~= "",
		LayoutOrder = 2,
	})
	return block
end

local function row(self: any, body: Frame, options: any, controlWidth: number, controlHeight: number): Frame
	list(body, 12, { FillDirection = HORIZONTAL, VerticalAlignment = MIDDLE })
	titleBlock(self, body, options, controlWidth + 12)
	return create("Frame", { Name = "Control", Size = px(controlWidth, controlHeight), LayoutOrder = 2 }, body)
end

local function valueCore(self: any, options: any, initial: any, normalize: (any) -> any, render: (any, boolean) -> (), same: ((any, any) -> boolean)?)
	local listeners: { (any) -> () } = {}
	local equal = same or function(a, b)
		return a == b
	end
	self.Value = normalize(initial)
	function self.Get(_: any)
		return self.Value
	end
	function self.Set(_: any, value: any, silent: boolean?)
		local new = normalize(value)
		local changed = not equal(new, self.Value)
		self.Value = new
		render(new, false)
		if changed and self.Flagged then
			self.Context.Window.Changed()
		end
		if changed and not silent then
			run(options.Callback, new)
			for _, listener in table.clone(listeners) do
				run(listener, new)
			end
		end
	end
	function self.OnChanged(_: any, callback: (any) -> ())
		table.insert(listeners, callback)
		return function()
			local index = table.find(listeners, callback)
			if index then
				table.remove(listeners, index)
			end
		end
	end
	render(self.Value, true)
end

local function decimals(step: number): number
	local shown = string.format("%.6f", step):gsub("0+$", "")
	local dot = string.find(shown, ".", 1, true)
	return if dot then #shown - dot else 0
end

local function snapNumber(value: number, min: number, max: number, step: number): number
	local snapped = if step > 0 then min + math.floor((value - min) / step + 0.5) * step else value
	local power = 10 ^ decimals(step)
	return math.clamp(math.floor(snapped * power + 0.5) / power, min, max)
end

local function commas(value: number): string
	local whole, rest = string.match(tostring(value), "^(%-?%d+)(.*)$")
	if not whole then
		return tostring(value)
	end
	local grouped = whole:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", ""):gsub("^%-,", "-")
	return grouped .. (rest or "")
end

local function compact(value: number): string
	local magnitude = math.abs(value)
	if magnitude >= 1e9 then
		return (string.format("%.1fB", value / 1e9):gsub("%.0B", "B"))
	elseif magnitude >= 1e6 then
		return (string.format("%.1fM", value / 1e6):gsub("%.0M", "M"))
	elseif magnitude >= 1e4 then
		return (string.format("%.1fK", value / 1e3):gsub("%.0K", "K"))
	end
	return commas(math.floor(value * 100 + 0.5) / 100)
end

local function field(parent: Instance, props: { [string]: any }): (Frame, UIStroke)
	local frame = create("Frame", { BackgroundColor3 = "Control" })
	for property, value in props do
		frame[property] = value
	end
	corner(frame, 8)
	local outline = stroke(frame, "ControlBorder")
	frame.Parent = parent
	return frame, outline
end

local function input(parent: Instance, props: { [string]: any }): TextBox
	local box = create("TextBox", {
		FontFace = Font.new(FONT, MEDIUM),
		TextSize = 14,
		TextColor3 = "Text",
		PlaceholderColor3 = "TextFaint",
		Text = "",
		ClearTextOnFocus = false,
		TextXAlignment = Enum.TextXAlignment.Left,
		ClipsDescendants = true,
	})
	for property, value in props do
		box[property] = value
	end
	box.Parent = parent
	return box
end

Elements.Label = function(context: Context, options: any): any
	if type(options) == "string" then
		options = { Text = options }
	end
	requireOptions("Label", options, "Text")
	local self, body = baseElement(context, "Label", options)
	if options.Icon then
		icon(body, options.Icon, 14, if options.Muted then "TextMuted" else "TextSoft")
	end
	local label = text(body, options.Text, 14, MEDIUM, if options.Muted then "TextMuted" else "TextSoft", {
		Position = px(if options.Icon then 22 else 0, 0),
		Size = UDim2.new(1, if options.Icon then -22 else 0, 0, 14),
		AutomaticSize = AUTO_Y,
		TextWrapped = true,
		RichText = true,
		TextTruncate = NO_TRUNCATE,
	})
	function self.SetText(_: any, value: string)
		label.Text = value
	end
	return self
end

Elements.Paragraph = function(context: Context, options: any): any
	requireOptions("Paragraph", options, "Text")
	local self, body = baseElement(context, "Paragraph", options)
	list(body, 6)
	if options.Title then
		self.TitleLabel = text(body, options.Title, 14, MEDIUM, "Text", { Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 1 })
	end
	local label = text(body, options.Text, 13, REGULAR, "TextMuted", {
		Size = UDim2.new(1, 0, 0, 13),
		AutomaticSize = AUTO_Y,
		TextWrapped = true,
		RichText = true,
		LineHeight = 16 / 13,
		TextTruncate = NO_TRUNCATE,
		LayoutOrder = 2,
	})
	function self.SetText(_: any, value: string)
		label.Text = value
	end
	return self
end

Elements.Divider = function(context: Context, options: any): any
	local caption: string? = if type(options) == "string" then options else nil
	local self, body = baseElement(context, "Divider", {})
	local holder = create("Frame", { Size = UDim2.new(1, 0, 0, if caption then 12 else 1) }, body)
	if caption then
		local width = measure(caption, 12, MEDIUM)
		text(holder, caption, 12, MEDIUM, "TextFaint", { Size = UDim2.new(0, width + 2, 1, 0) })
		create("Frame", { BackgroundColor3 = "CardBorder", Position = px(width + 12, 6), Size = UDim2.new(1, -width - 12, 0, 1) }, holder)
	else
		create("Frame", { BackgroundColor3 = "CardBorder", Size = UDim2.new(1, 0, 0, 1) }, holder)
	end
	return self
end

Elements.Button = function(context: Context, options: any): any
	requireOptions("Button", options, "Title")
	local self, body = baseElement(context, "Button", options)
	local handle = makeButton(body, options)
	function self.SetTitle(_: any, title: string)
		self.Title = title
		handle.SetTitle(title)
	end
	function self.SetLoading(_: any, loading: boolean)
		handle.SetLoading(loading)
	end
	function self.Press(_: any)
		handle.Press()
	end
	return self
end

local function distribute(frame: GuiObject, children: { any }, gap: number, perRow: (number) -> number, height: number)
	local function layout()
		local width = frame.AbsoluteSize.X
		if width <= 0 then
			return
		end
		local columns = math.max(1, math.min(perRow(width), #children))
		local rows = math.ceil(#children / columns)
		for index, child in children do
			local line = (index - 1) // columns
			local slot = (index - 1) % columns
			local inLine = if line == rows - 1 then #children - line * columns else columns
			local total = width - gap * (inLine - 1)
			local left = round(total * slot / inLine) + gap * slot
			local right = round(total * (slot + 1) / inLine) + gap * slot
			child.Position = px(left, line * (height + gap))
			child.Size = px(right - left, height)
		end
		frame.Size = UDim2.new(1, 0, 0, rows * height + (rows - 1) * gap)
	end
	frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
	layout()
end

Elements.ButtonRow = function(context: Context, options: any): any
	if type(options) ~= "table" or #options == 0 then
		error("AddButtonRow expects a list of button options", 3)
	end
	local self, body = baseElement(context, "ButtonRow", {})
	local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 32) }, body)
	local buttons = {}
	for _, entry in options do
		table.insert(buttons, makeButton(holder, entry).Button)
	end
	distribute(holder, buttons, 8, function()
		return #buttons
	end, 32)
	return self
end

Elements.Toggle = function(context: Context, options: any): any
	requireOptions("Toggle", options, "Title")
	local self, body = baseElement(context, "Toggle", options)
	local control = row(self, body, options, 32, 18)
	local track = create("Frame", { BackgroundColor3 = "Background", Size = px(32, 18) }, control)
	corner(track, 9)
	local outline = stroke(track, "ControlBorder")
	local thumb = create("Frame", { BackgroundColor3 = "Inverse", Position = px(3, 3), Size = px(12, 12) }, track)
	corner(thumb, 6)
	local pressed = false
	local function place(value: boolean, instant: boolean)
		local width = if pressed then 15 else 12
		local size = px(width, 12)
		local position = px(if value then 32 - 3 - width else 3, 3)
		if instant then
			thumb.Size = size
			thumb.Position = position
		else
			motion(thumb, "Size", size, 34, 1)
			motion(thumb, "Position", position, 34, 0.9)
		end
	end
	valueCore(self, options, options.Default == true, function(value)
		return value == true
	end, function(value, instant)
		paint(track, "BackgroundColor3", if value then "Accent" else "Background", instant)
		paint(thumb, "BackgroundColor3", if value then "AccentText" else "Inverse", instant)
		motion(outline, "Transparency", if value then 1 else 0, 30)
		place(value, instant)
	end)
	local hit = create("TextButton", { Size = UDim2.fromScale(1, 1), ZIndex = 5 }, self.Root)
	hoverable(hit, function(hovered, down)
		pressed = down
		place(self.Value, false)
		paint(outline, "Color", if hovered then "TextFaint" else "ControlBorder")
	end)
	hit.Activated:Connect(function()
		self:Set(not self.Value)
	end)
	return self
end

local function checkMark(parent: Instance, position: UDim2, round8: boolean): (Frame, (boolean, boolean) -> (), UIStroke)
	local box = create("Frame", { BackgroundColor3 = "Background", Position = position, Size = px(16, 16) }, parent)
	corner(box, if round8 then 8 else 5)
	local outline = stroke(box, "ControlBorder")
	local mark: GuiObject
	if round8 then
		mark = create("Frame", { BackgroundColor3 = "AccentText", BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0.5), Position = px(8, 8), Size = px(6, 6) }, box)
		corner(mark, 3)
	else
		mark = icon(box, "check", 12, "AccentText", { Position = px(2, 2), ImageTransparency = 1 })
	end
	local property = if round8 then "BackgroundTransparency" else "ImageTransparency"
	return box, function(on, instant)
		paint(box, "BackgroundColor3", if on then "Accent" else "Background", instant)
		if instant then
			(mark :: any)[property] = if on then 0 else 1
			outline.Transparency = if on then 1 else 0
		else
			motion(mark, property, if on then 0 else 1, 34)
			motion(outline, "Transparency", if on then 1 else 0, 34)
		end
	end, outline
end

Elements.Checkbox = function(context: Context, options: any): any
	requireOptions("Checkbox", options, "Title")
	local self, body = baseElement(context, "Checkbox", options)
	local _, set, outline = checkMark(body, px(0, 0), false)
	local holder = create("Frame", { Position = px(26, 1), Size = UDim2.new(1, -26, 0, 15), AutomaticSize = AUTO_Y }, body)
	titleBlock(self, holder, options, 0)
	valueCore(self, options, options.Default == true, function(value)
		return value == true
	end, set)
	local hit = create("TextButton", { Size = UDim2.fromScale(1, 1), ZIndex = 5 }, self.Root)
	hoverable(hit, function(hovered)
		paint(outline, "Color", if hovered then "TextFaint" else "ControlBorder")
	end)
	hit.Activated:Connect(function()
		self:Set(not self.Value)
	end)
	return self
end

Elements.Radio = function(context: Context, options: any): any
	requireOptions("Radio", options, "Options")
	local self, body = baseElement(context, "Radio", options)
	list(body, 4)
	if options.Title then
		titleBlock(self, body, options, 0)
	end
	local setters: { [string]: (boolean, boolean) -> () } = {}
	for index, name in options.Options do
		local line = create("TextButton", { Size = UDim2.new(1, 0, 0, 26), LayoutOrder = index + 1 }, body)
		local _, set, outline = checkMark(line, px(0, 5), true)
		text(line, name, 14, MEDIUM, "TextSoft", { Position = px(26, 0), Size = UDim2.new(1, -26, 1, 0) })
		setters[name] = set
		hoverable(line, function(hovered)
			paint(outline, "Color", if hovered then "TextFaint" else "ControlBorder")
		end)
		line.Activated:Connect(function()
			self:Set(name)
		end)
	end
	valueCore(self, options, options.Default or options.Options[1], function(value)
		return if table.find(options.Options, value) then value else self.Value or options.Options[1]
	end, function(value, instant)
		for name, set in setters do
			set(name == value, instant)
		end
	end)
	return self
end

Elements.Segmented = function(context: Context, options: any): any
	requireOptions("Segmented", options, "Options")
	local self, body = baseElement(context, "Segmented", options)
	list(body, 8)
	if options.Title then
		titleBlock(self, body, options, 0)
	end
	local count = #options.Options
	local track = create("Frame", { BackgroundColor3 = "Control", Size = UDim2.new(1, 0, 0, 32), LayoutOrder = 2 }, body)
	corner(track, 8)
	local inner = create("Frame", { Position = px(2, 2), Size = UDim2.new(1, -4, 1, -4) }, track)
	local pill = create("Frame", { BackgroundColor3 = "Track", Size = UDim2.new(1 / count, 0, 1, 0) }, inner)
	corner(pill, 6)
	local buttons: { any } = {}
	local function cell(index: number): (number, number)
		local width = inner.AbsoluteSize.X
		local left = round(width * (index - 1) / count)
		return left, round(width * index / count) - left
	end
	stroke(pill, "ControlBorder")
	local labels: { [string]: TextLabel } = {}
	for index, name in options.Options do
		local button = create("TextButton", { Position = UDim2.fromScale((index - 1) / count, 0), Size = UDim2.fromScale(1 / count, 1), ZIndex = 2 }, inner)
		local label = text(button, name, 13, MEDIUM, "TextMuted", { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER })
		labels[name] = label
		buttons[index] = button
		hoverable(button, function(hovered)
			if self.Value ~= name then
				paint(label, "TextColor3", if hovered then "TextSoft" else "TextMuted")
			end
		end)
		button.Activated:Connect(function()
			self:Set(name)
		end)
	end
	valueCore(self, options, options.Default or options.Options[1], function(value)
		return if table.find(options.Options, value) then value else self.Value or options.Options[1]
	end, function(value, instant)
		local index = table.find(options.Options, value) or 1
		local left, width = cell(index)
		local target = px(left, 0)
		pill.Size = UDim2.new(0, width, 1, 0)
		if instant then
			stopMotion(pill, "Position")
			pill.Position = target
		else
			motion(pill, "Position", target, 30, 0.95)
		end
		for name, label in labels do
			paint(label, "TextColor3", if name == value then "Text" else "TextMuted", instant)
		end
	end)
	local function arrange()
		for index, button in buttons do
			local left, width = cell(index)
			button.Position = px(left, 0)
			button.Size = UDim2.new(0, width, 1, 0)
		end
		local left, width = cell(table.find(options.Options, self.Value) or 1)
		stopMotion(pill, "Position")
		pill.Position = px(left, 0)
		pill.Size = UDim2.new(0, width, 1, 0)
	end
	inner:GetPropertyChangedSignal("AbsoluteSize"):Connect(arrange)
	arrange()
	return self
end

local function sliderBase(self: any, body: Frame, options: any, count: number)
	local min: number = options.Min or 0
	local max: number = options.Max or 100
	local step: number = options.Step or 1
	if max <= min then
		error("Slider Max must be larger than Min", 4)
	end
	local format: (number) -> string = options.Format or function(value: number): string
		return tostring(value) .. (options.Suffix or "")
	end
	list(body, 8)
	local header = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 1 }, body)
	titleBlock(self, header, options, 96)
	local readout = input(header, {
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = px(90, 14),
		TextXAlignment = Enum.TextXAlignment.Right,
		TextEditable = count == 1,
		Active = count == 1,
	})
	bind(readout, "TextColor3", "TextMuted")
	readout.TextColor3 = theme.TextMuted
	local zone = create("Frame", { Size = UDim2.new(1, 0, 0, 14), Active = true, LayoutOrder = 2 }, body)
	local rail = create("Frame", { BackgroundColor3 = "Track", Position = px(0, 5), Size = UDim2.new(1, 0, 0, 4) }, zone)
	corner(rail, 2)
	local lane = create("Frame", { Position = px(7, 0), Size = UDim2.new(1, -14, 1, 0) }, zone)
	local fill = create("Frame", { BackgroundColor3 = "Accent", Position = px(-7, 5), Size = px(7, 4) }, lane)
	corner(fill, 2)
	local thumbs = {}
	for index = 1, count do
		local thumb = create("Frame", {
			BackgroundColor3 = "Inverse",
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = UDim2.fromScale(0, 0.5),
			Size = px(14, 14),
			ZIndex = 2,
		}, lane)
		corner(thumb, 8)
		thumbs[index] = thumb
	end
	local function toValue(x: number): number
		local alpha = math.clamp((x - lane.AbsolutePosition.X) / math.max(1, lane.AbsoluteSize.X), 0, 1)
		return snapNumber(min + (max - min) * alpha, min, max, step)
	end
	local function toAlpha(value: number): number
		return (value - min) / (max - min)
	end
	return {
		Min = min,
		Max = max,
		Step = step,
		Format = format,
		Readout = readout,
		Zone = zone,
		Fill = fill,
		Thumbs = thumbs,
		ToValue = toValue,
		ToAlpha = toAlpha,
	}
end

Elements.Slider = function(context: Context, options: any): any
	requireOptions("Slider", options, "Title")
	local self, body = baseElement(context, "Slider", options)
	local base = sliderBase(self, body, options, 1)
	local thumb = base.Thumbs[1]
	local dragging, hovering = false, false
	valueCore(self, options, options.Default or base.Min, function(value)
		return snapNumber(tonumber(value) or base.Min, base.Min, base.Max, base.Step)
	end, function(value, instant)
		local alpha = base.ToAlpha(value)
		local at, width = UDim2.fromScale(alpha, 0.5), UDim2.new(alpha, 7, 0, 4)
		if instant then
			thumb.Position = at
			base.Fill.Size = width
		else
			motion(thumb, "Position", at, 42, 1)
			motion(base.Fill, "Size", width, 42, 1)
		end
		if not base.Readout:IsFocused() then
			base.Readout.Text = base.Format(value)
		end
	end)
	local function size()
		motion(thumb, "Size", if dragging then px(18, 18) elseif hovering then px(16, 16) else px(14, 14), 34)
	end
	base.Zone.MouseEnter:Connect(function()
		hovering = true
		size()
	end)
	base.Zone.MouseLeave:Connect(function()
		hovering = false
		size()
	end)
	draggable(base.Zone, function(position)
		dragging = true
		size()
		self:Set(base.ToValue(position.X))
		return true
	end, function(position)
		self:Set(base.ToValue(position.X))
	end, function()
		dragging = false
		size()
	end)
	base.Readout.Focused:Connect(function()
		paint(base.Readout, "TextColor3", "Text")
		base.Readout.Text = tostring(self.Value)
		base.Readout.SelectionStart = 1
		base.Readout.CursorPosition = #base.Readout.Text + 1
	end)
	base.Readout.FocusLost:Connect(function()
		paint(base.Readout, "TextColor3", "TextMuted")
		self:Set(tonumber(base.Readout.Text) or self.Value)
		base.Readout.Text = base.Format(self.Value)
	end)
	return self
end

Elements.RangeSlider = function(context: Context, options: any): any
	requireOptions("RangeSlider", options, "Title")
	local self, body = baseElement(context, "RangeSlider", options)
	local base = sliderBase(self, body, options, 2)
	valueCore(self, options, options.Default or { base.Min, base.Max }, function(value)
		local a = snapNumber(tonumber(value[1]) or base.Min, base.Min, base.Max, base.Step)
		local b = snapNumber(tonumber(value[2]) or base.Max, base.Min, base.Max, base.Step)
		return { math.min(a, b), math.max(a, b) }
	end, function(value, instant)
		local a, b = base.ToAlpha(value[1]), base.ToAlpha(value[2])
		local at, width = UDim2.new(a, 0, 0, 5), UDim2.new(b - a, 0, 0, 4)
		if instant then
			base.Thumbs[1].Position = UDim2.fromScale(a, 0.5)
			base.Thumbs[2].Position = UDim2.fromScale(b, 0.5)
			base.Fill.Position = at
			base.Fill.Size = width
		else
			motion(base.Thumbs[1], "Position", UDim2.fromScale(a, 0.5), 42)
			motion(base.Thumbs[2], "Position", UDim2.fromScale(b, 0.5), 42)
			motion(base.Fill, "Position", at, 42)
			motion(base.Fill, "Size", width, 42)
		end
		base.Readout.Text = base.Format(value[1]) .. " - " .. base.Format(value[2])
	end, function(a, b)
		return a[1] == b[1] and a[2] == b[2]
	end)
	local held = 1
	local function drag(position: Vector2)
		local value = base.ToValue(position.X)
		local other = self.Value[3 - held]
		if held == 1 then
			self:Set({ math.min(value, other), other })
		else
			self:Set({ other, math.max(value, other) })
		end
	end
	draggable(base.Zone, function(position)
		local value = base.ToValue(position.X)
		local a, b = math.abs(value - self.Value[1]), math.abs(value - self.Value[2])
		held = if a < b or (a == b and value < self.Value[1]) then 1 else 2
		motion(base.Thumbs[held], "Size", px(18, 18), 34)
		drag(position)
		return true
	end, drag, function()
		motion(base.Thumbs[held], "Size", px(14, 14), 34)
	end)
	return self
end

Elements.Stepper = function(context: Context, options: any): any
	requireOptions("Stepper", options, "Title")
	local self, body = baseElement(context, "Stepper", options)
	local control = row(self, body, options, 104, 28)
	local frame, outline = field(control, { Size = UDim2.fromScale(1, 1) })
	local min: number, max: number, step: number = options.Min or -math.huge, options.Max or math.huge, options.Step or 1
	local box = input(frame, { Position = px(28, 0), Size = UDim2.new(1, -56, 1, 0), TextXAlignment = CENTER, TextSize = 14 })
	valueCore(self, options, options.Default or (if min > -math.huge then min else 0), function(value)
		local number = tonumber(value) or 0
		if min > -math.huge then
			return snapNumber(number, min, max, step)
		end
		local power = 10 ^ math.max(decimals(step), 0)
		return math.min(math.floor(number * power + 0.5) / power, max)
	end, function(value)
		if not box:IsFocused() then
			box.Text = tostring(value)
		end
	end)
	local function side(name: string, x: UDim2, direction: number)
		local button = create("TextButton", { Position = x, Size = px(28, 28) }, frame)
		local glyph = icon(button, name, 12, "TextMuted", { Position = px(8, 8) })
		local held = 0
		hoverable(button, function(hovered)
			paint(glyph, "ImageColor3", if hovered then "Text" else "TextMuted")
		end)
		button.MouseButton1Down:Connect(function()
			held += 1
			local token = held
			self:Set(self.Value + step * direction)
			task.delay(0.4, function()
				while held == token and frame.Parent do
					self:Set(self.Value + step * direction)
					task.wait(0.06)
				end
			end)
		end)
		local function release()
			held += 1
		end
		button.MouseButton1Up:Connect(release)
		button.MouseLeave:Connect(release)
	end
	side("minus", px(0, 0), -1)
	side("plus", UDim2.new(1, -28, 0, 0), 1)
	box.Focused:Connect(function()
		paint(outline, "Color", "Accent")
	end)
	box.FocusLost:Connect(function()
		paint(outline, "Color", "ControlBorder")
		self:Set(tonumber(box.Text) or self.Value)
		box.Text = tostring(self.Value)
	end)
	return self
end

Elements.Textbox = function(context: Context, options: any): any
	requireOptions("Textbox", options, "Title")
	local self, body = baseElement(context, "Textbox", options)
	local wide = options.Wide or options.Multiline
	local height = if options.Multiline then (options.Lines or 3) * 17 + 18 else if wide then 34 else 28
	local holder: Frame
	if wide then
		list(body, 8)
		titleBlock(self, body, options, 0)
		holder = create("Frame", { Size = UDim2.new(1, 0, 0, height), LayoutOrder = 2 }, body)
	else
		holder = row(self, body, options, options.Width or 124, height)
	end
	local frame, outline = field(holder, { Size = UDim2.fromScale(1, 1), ClipsDescendants = true })
	local box = input(frame, {
		Position = px(10, if options.Multiline then 9 else 0),
		Size = if options.Multiline then UDim2.new(1, -20, 1, -18) else UDim2.new(1, -20, 1, 0),
		PlaceholderText = options.Placeholder or "",
		MultiLine = options.Multiline == true,
		TextWrapped = options.Multiline == true,
		TextYAlignment = if options.Multiline then Enum.TextYAlignment.Top else Enum.TextYAlignment.Center,
		ClearTextOnFocus = options.ClearOnFocus == true,
	})
	local function clean(value: any): string
		local result = tostring(value or "")
		if options.Numeric then
			local sign = if string.sub(result, 1, 1) == "-" then "-" else ""
			local digits = result:gsub("[^%d%.]", "")
			local first = string.find(digits, ".", 1, true)
			if first then
				digits = string.sub(digits, 1, first) .. string.sub(digits, first + 1):gsub("%.", "")
			end
			result = sign .. digits
		end
		if options.MaxLength then
			local limit = utf8.offset(result, options.MaxLength + 1)
			if limit then
				result = string.sub(result, 1, limit - 1)
			end
		end
		return result
	end
	valueCore(self, options, options.Default or "", clean, function(value)
		if box.Text ~= value then
			box.Text = value
		end
	end)
	box:GetPropertyChangedSignal("Text"):Connect(function()
		local cleaned = clean(box.Text)
		if cleaned ~= box.Text then
			box.Text = cleaned
			return
		end
		if options.Live and box:IsFocused() then
			self:Set(cleaned)
		end
	end)
	hoverable(frame, function(hovered)
		if not box:IsFocused() then
			paint(outline, "Color", if hovered then "TextFaint" else "ControlBorder")
		end
	end)
	box.Focused:Connect(function()
		paint(outline, "Color", "Accent")
	end)
	box.FocusLost:Connect(function(entered)
		paint(outline, "Color", "ControlBorder")
		self:Set(box.Text)
		if entered then
			run(options.OnEnter, self.Value)
		end
	end)
	function self.Focus(_: any)
		box:CaptureFocus()
	end
	return self
end

local ITEM_HEIGHT = 30
local ITEM_GAP = 4
local ITEM_STRIDE = ITEM_HEIGHT + ITEM_GAP

Elements.Dropdown = function(context: Context, options: any): any
	requireOptions("Dropdown", options, "Title", "Options")
	local self, body = baseElement(context, "Dropdown", options)
	local multi = options.Multi == true
	local items: { { Label: string, Value: any, Icon: string? } } = {}
	local function load(source: { any })
		items = {}
		for _, entry in source do
			if type(entry) == "table" then
				table.insert(items, { Label = tostring(entry.Label or entry.Value), Value = if entry.Value == nil then entry.Label else entry.Value, Icon = entry.Icon })
			else
				table.insert(items, { Label = tostring(entry), Value = entry })
			end
		end
	end
	load(options.Options)

	local holder: Frame
	if options.Wide then
		list(body, 8)
		titleBlock(self, body, options, 0)
		holder = create("Frame", { Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 2 }, body)
	else
		holder = row(self, body, options, options.Width or 124, 28)
	end
	local frame = create("TextButton", { BackgroundColor3 = "Control", Size = UDim2.fromScale(1, 1) }, holder)
	corner(frame, 8)
	local outline = stroke(frame, "ControlBorder")
	local label = text(frame, "", 14, MEDIUM, "Text", { Position = px(10, 0), Size = UDim2.new(1, -36, 1, 0) })
	local chevron = icon(frame, "chevron-down", 14, "TextMuted", { AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -9, 0.5, 0) })

	local function isSelected(value: any): boolean
		if multi then
			return table.find(self.Value, value) ~= nil
		end
		return self.Value == value
	end
	local refresh: (() -> ())? = nil
	local popover: Popover? = nil

	local function contains(value: any): boolean
		for _, item in items do
			if item.Value == value then
				return true
			end
		end
		return false
	end
	local initial = options.Default
	if initial == nil then
		if multi then
			initial = {}
		elseif not options.AllowNone and not options.Placeholder and items[1] then
			initial = items[1].Value
		end
	end
	valueCore(self, options, initial, function(value)
		if multi then
			local result = {}
			local wanted = if type(value) == "table" then value elseif value == nil then {} else { value }
			for _, item in items do
				if table.find(wanted, item.Value) then
					table.insert(result, item.Value)
				end
			end
			return result
		end
		return if value ~= nil and contains(value) then value else nil
	end, function(value, instant)
		local names = {}
		for _, item in items do
			if multi and table.find(value, item.Value) or (not multi and item.Value == value and value ~= nil) then
				table.insert(names, item.Label)
			end
		end
		local empty = #names == 0
		label.Text = if empty then options.Placeholder or "None" elseif #names > 2 then `{#names} selected` else table.concat(names, ", ")
		paint(label, "TextColor3", if empty then "TextFaint" else "Text", instant)
		if refresh then
			refresh()
		end
	end, function(a, b)
		if not multi then
			return a == b
		end
		if #a ~= #b then
			return false
		end
		for index, value in a do
			if b[index] ~= value then
				return false
			end
		end
		return true
	end)

	local function choose(item: any)
		if multi then
			local copy = table.clone(self.Value)
			local index = table.find(copy, item.Value)
			if index then
				table.remove(copy, index)
			else
				table.insert(copy, item.Value)
			end
			self:Set(copy)
		else
			if options.AllowNone and self.Value == item.Value then
				self:Set(nil)
			else
				self:Set(item.Value)
			end
			if popover then
				popover.Close()
			end
		end
	end

	function self.Open(_: any)
		if popover or self.Disabled then
			return
		end
		local searchable = options.Search == true
		local top = if searchable then 37 else 0
		local maxVisible: number = options.MaxVisible or 6
		local filtered = items
		local active = 0
		local function heightFor(count: number): number
			return top + 10 + math.max(1, math.min(count, maxVisible)) * ITEM_STRIDE - ITEM_GAP
		end
		local connections: { RBXScriptConnection } = {}
		local width = math.max(round(frame.AbsoluteSize.X), if searchable then 190 else 160)
		local opened = openPopover(frame, width, heightFor(#items), not options.Wide, function()
			popover = nil
			refresh = nil
			for _, connection in connections do
				connection:Disconnect()
			end
			motion(chevron, "Rotation", 0, 28)
			paint(outline, "Color", "ControlBorder")
		end)
		popover = opened
		motion(chevron, "Rotation", 180, 28)
		paint(outline, "Color", "TextFaint")

		local scroll = create("ScrollingFrame", {
			Position = px(0, top + 5),
			Size = UDim2.new(1, 0, 1, -top - 10),
			CanvasSize = px(0, #items * ITEM_STRIDE - ITEM_GAP),
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = "Track",
			ScrollingDirection = SCROLL_Y,
			ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
		}, opened.Frame)
		local empty = text(opened.Frame, "No results", 14, MEDIUM, "TextFaint", {
			Position = px(0, top + 5),
			Size = UDim2.new(1, 0, 0, ITEM_HEIGHT),
			TextXAlignment = CENTER,
			Visible = #items == 0,
		})
		local pool: { any } = {}
		for slot = 1, maxVisible + 2 do
			local rowButton = create("TextButton", { BackgroundColor3 = "Selected", BackgroundTransparency = 1, Size = UDim2.new(1, -10, 0, ITEM_HEIGHT), Visible = false }, scroll)
			corner(rowButton, 6)
			local glyph = icon(rowButton, "check", 16, "TextSoft", { Position = px(9, 7), Visible = false })
			local name = text(rowButton, "", 14, MEDIUM, "TextSoft", { Position = px(10, 0), Size = UDim2.new(1, -40, 1, 0) })
			local mark = icon(rowButton, "check", 14, "Text", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -9, 0, 8), ImageTransparency = 1 })
			local entry = { Button = rowButton, Glyph = glyph, Name = name, Mark = mark, Index = 0, Item = nil :: any }
			pool[slot] = entry
			rowButton.MouseEnter:Connect(function()
				if entry.Index > 0 then
					active = entry.Index
					if refresh then
						refresh()
					end
				end
			end)
			rowButton.Activated:Connect(function()
				if entry.Item then
					choose(entry.Item)
				end
			end)
		end
		local function draw()
			local first = math.max(0, math.floor(scroll.CanvasPosition.Y / ITEM_STRIDE))
			for slot = 1, #pool do
				local index = first + ((slot - 1 - first) % #pool) + 1
				local entry = pool[slot]
				local item = filtered[index]
				local fresh = entry.Item ~= item or entry.Index ~= index
				entry.Index = index
				entry.Item = item
				entry.Button.Visible = item ~= nil
				if item then
					local selected = isSelected(item.Value)
					entry.Button.Position = px(5, (index - 1) * ITEM_STRIDE)
					entry.Name.Text = item.Label
					entry.Glyph.Visible = item.Icon ~= nil
					if item.Icon then
						setIcon(entry.Glyph, item.Icon)
					end
					entry.Name.Position = px(if item.Icon then 34 else 10, 0)
					entry.Name.Size = UDim2.new(1, if item.Icon then -64 else -40, 1, 0)
					paint(entry.Name, "TextColor3", if selected then "Text" else "TextSoft", fresh)
					local fillAlpha = if index == active then 0.2 elseif selected then 0.55 else 1
					if fresh then
						stopMotion(entry.Button, "BackgroundTransparency")
						stopMotion(entry.Mark, "ImageTransparency")
						entry.Button.BackgroundTransparency = fillAlpha
						entry.Mark.ImageTransparency = if selected then 0 else 1
					else
						motion(entry.Button, "BackgroundTransparency", fillAlpha, 40)
						motion(entry.Mark, "ImageTransparency", if selected then 0 else 1, 34)
					end
				end
			end
		end
		refresh = draw
		table.insert(connections, scroll:GetPropertyChangedSignal("CanvasPosition"):Connect(draw) :: RBXScriptConnection)

		local function reveal()
			local view = scroll.AbsoluteSize.Y
			local at = (active - 1) * ITEM_STRIDE
			if at < scroll.CanvasPosition.Y then
				scroll.CanvasPosition = Vector2.new(0, at)
			elseif at + ITEM_HEIGHT > scroll.CanvasPosition.Y + view then
				scroll.CanvasPosition = Vector2.new(0, at + ITEM_HEIGHT - view)
			end
		end
		if searchable then
			icon(opened.Frame, "search", 14, "TextFaint", { Position = px(12, 11) })
			create("Frame", { BackgroundColor3 = "PopupBorder", Position = px(0, 36), Size = UDim2.new(1, 0, 0, 1) }, opened.Frame)
			local box = input(opened.Frame, { Position = px(34, 0), Size = UDim2.new(1, -44, 0, 36), PlaceholderText = "Search..." })
			box:GetPropertyChangedSignal("Text"):Connect(function()
				local query = string.lower(box.Text)
				if query == "" then
					filtered = items
				else
					local starts: { any }, others: { any } = {}, {}
					for _, item in items do
						local at = string.find(string.lower(item.Label), query, 1, true)
						if at == 1 then
							table.insert(starts, item)
						elseif at then
							table.insert(others, item)
						end
					end
					filtered = table.move(others, 1, #others, #starts + 1, starts)
				end
				active = if query ~= "" and #filtered > 0 then 1 else 0
				scroll.CanvasPosition = Vector2.zero
				scroll.CanvasSize = px(0, #filtered * ITEM_STRIDE - ITEM_GAP)
				empty.Visible = #filtered == 0
				opened.SetHeight(heightFor(#filtered))
				draw()
			end)
			if UserInputService.PreferredInput == Enum.PreferredInput.KeyboardAndMouse then
				task.defer(function()
					if popover == opened then
						box:CaptureFocus()
					end
				end)
			end
			box.FocusLost:Connect(function(entered)
				if entered and popover == opened and filtered[active] then
					choose(filtered[active])
				end
			end)
		end
		table.insert(connections, UserInputService.InputBegan:Connect(function(key)
			if #filtered == 0 then
				return
			end
			if key.KeyCode == Enum.KeyCode.Down then
				active = active % #filtered + 1
			elseif key.KeyCode == Enum.KeyCode.Up then
				active = if active <= 1 then #filtered else active - 1
			elseif key.KeyCode == Enum.KeyCode.Return and not searchable and filtered[active] then
				choose(filtered[active])
				return
			else
				return
			end
			reveal()
			draw()
		end))
		for index, item in items do
			if isSelected(item.Value) then
				local offset = math.clamp((index - maxVisible // 2) * ITEM_STRIDE, 0, math.max(0, (#items - maxVisible) * ITEM_STRIDE))
				scroll.CanvasPosition = Vector2.new(0, offset)
				break
			end
		end
		draw()
	end
	function self.SetOptions(_: any, source: { any })
		if popover then
			popover.Close()
		end
		load(source)
		self:Set(self.Value)
	end
	hoverable(frame, function(hovered, pressed)
		if not popover then
			paint(outline, "Color", if hovered then "TextFaint" else "ControlBorder")
		end
		paint(frame, "BackgroundColor3", if pressed then "ControlHover" else "Control")
	end)
	frame.Activated:Connect(function()
		self:Open()
	end)
	self.Cleanup = function()
		if popover then
			popover.Close()
		end
	end
	self.Save = function(value: any)
		return value
	end
	return self
end

local keyNames: { [string]: string } = {
	LeftControl = "L Ctrl",
	RightControl = "R Ctrl",
	LeftShift = "L Shift",
	RightShift = "R Shift",
	LeftAlt = "L Alt",
	RightAlt = "R Alt",
	Return = "Enter",
	MouseButton1 = "Mouse 1",
	MouseButton2 = "Mouse 2",
	MouseButton3 = "Mouse 3",
	One = "1",
	Two = "2",
	Three = "3",
	Four = "4",
	Five = "5",
	Six = "6",
	Seven = "7",
	Eight = "8",
	Nine = "9",
	Zero = "0",
}

local listeningKeybind: any = nil

Elements.Keybind = function(context: Context, options: any): any
	requireOptions("Keybind", options, "Title")
	local self, body = baseElement(context, "Keybind", options)
	local control = row(self, body, options, 96, 28)
	local chip = create("TextButton", {
		BackgroundColor3 = "Control",
		AnchorPoint = Vector2.new(1, 0),
		Position = UDim2.fromScale(1, 0),
		Size = px(40, 28),
		ClipsDescendants = true,
	}, control)
	corner(chip, 8)
	local outline = stroke(chip, "ControlBorder")
	local label = text(chip, "", 13, MEDIUM, "TextSoft", { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER })
	local mode: string = options.Mode or "Press"
	local listening = false
	local resizeToken = 0
	self.Active = false

	local function show(value: string, instant: boolean?)
		label.Text = value
		resizeToken += 1
		local token = resizeToken
		task.spawn(function()
			local width = math.clamp(measure(value, 13, MEDIUM) + 22, 32, 96)
			if token == resizeToken then
				if instant then
					chip.Size = px(width, 28)
				else
					motion(chip, "Size", px(width, 28), 34)
				end
			end
		end)
	end
	local function nameOf(value: EnumItem?): string
		if not value then
			return "None"
		end
		return keyNames[value.Name] or value.Name
	end
	local rebindOptions = { Callback = options.OnRebind }
	valueCore(self, rebindOptions, options.Default, function(value)
		return if typeof(value) == "EnumItem" then value else nil
	end, function(value, instant)
		show(nameOf(value), instant)
		if self.Active then
			self.Active = false
			if mode ~= "Press" then
				run(options.Callback, false)
			end
		end
	end)
	local function stop()
		listening = false
		if listeningKeybind == self then
			listeningKeybind = nil
		end
		show(nameOf(self.Value))
		paint(outline, "Color", "ControlBorder")
	end
	chip.Activated:Connect(function()
		if listeningKeybind then
			listeningKeybind.StopListening()
		end
		listening = true
		listeningKeybind = self
		show("Press a key")
		paint(outline, "Color", "Accent")
	end)
	self.StopListening = stop
	hoverable(chip, function(hovered)
		if not listening then
			paint(outline, "Color", if hovered then "TextFaint" else "ControlBorder")
		end
	end)
	local function matches(event: InputObject): boolean
		local value = self.Value
		return value ~= nil and (event.KeyCode == value or event.UserInputType == value)
	end
	local began = UserInputService.InputBegan:Connect(function(event, processed)
		if listening then
			local chosen: EnumItem? = nil
			if event.UserInputType == Enum.UserInputType.Keyboard then
				if event.KeyCode == Enum.KeyCode.Backspace or event.KeyCode == Enum.KeyCode.Escape then
					self:Set(nil)
					stop()
					return
				end
				chosen = event.KeyCode
			elseif event.UserInputType == Enum.UserInputType.MouseButton2 or event.UserInputType == Enum.UserInputType.MouseButton3 then
				chosen = event.UserInputType
			elseif event.UserInputType == Enum.UserInputType.MouseButton1 or event.UserInputType == Enum.UserInputType.Touch then
				task.defer(function()
					if listening and listeningKeybind == self then
						stop()
					end
				end)
				return
			end
			if chosen and chosen.Name ~= "Unknown" then
				listening = false
				self:Set(chosen)
				stop()
			end
			return
		end
		if processed or listeningKeybind or self.Disabled or UserInputService:GetFocusedTextBox() or not matches(event) then
			return
		end
		if mode == "Toggle" then
			self.Active = not self.Active
			run(options.Callback, self.Active)
		elseif mode == "Hold" then
			self.Active = true
			run(options.Callback, true)
		else
			run(options.Callback, true)
		end
	end)
	local finished = UserInputService.InputEnded:Connect(function(event)
		if mode == "Hold" and self.Active and matches(event) then
			self.Active = false
			run(options.Callback, false)
		end
	end)
	self.Cleanup = function()
		began:Disconnect()
		finished:Disconnect()
		if listeningKeybind == self then
			listeningKeybind = nil
		end
	end
	self.Save = function(value: EnumItem?): any
		return if value then { Enum = tostring(value.EnumType), Name = value.Name } else { Enum = "None" }
	end
	self.Load = function(saved: any): any
		if type(saved) ~= "table" or saved.Enum == "None" then
			return nil
		end
		local group: any = if saved.Enum == "UserInputType" then Enum.UserInputType else Enum.KeyCode
		local ok, item = pcall(function()
			return group[saved.Name]
		end)
		return if ok then item else nil
	end
	self.Nullable = true
	return self
end

Elements.ColorPicker = function(context: Context, options: any): any
	requireOptions("ColorPicker", options, "Title")
	local self, body = baseElement(context, "ColorPicker", options)
	local control = row(self, body, options, 40, 22)
	local swatch = create("TextButton", { BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1) }, control)
	corner(swatch, 6)
	local outline = stroke(swatch, "ControlBorder")
	local h, s, v = 0, 0, 1
	local redraw: (() -> ())? = nil
	valueCore(self, options, options.Default or theme.Accent, function(value)
		return if typeof(value) == "Color3" then value else self.Value or theme.Accent
	end, function(value, instant)
		if instant then
			swatch.BackgroundColor3 = value
		else
			motion(swatch, "BackgroundColor3", value, 40)
		end
		if redraw then
			redraw()
		end
	end)
	hoverable(swatch, function(hovered)
		paint(outline, "Color", if hovered then "TextFaint" else "ControlBorder")
	end)
	local popover: Popover? = nil
	swatch.Activated:Connect(function()
		if popover then
			return
		end
		h, s, v = self.Value:ToHSV()
		local opened = openPopover(swatch, 212, 236, true, function()
			popover = nil
			redraw = nil
		end)
		popover = opened
		local square = create("Frame", { BackgroundColor3 = Color3.fromHSV(h, 1, 1), Position = px(12, 12), Size = px(188, 140), Active = true }, opened.Frame)
		corner(square, 6)
		local white = create("Frame", { BackgroundColor3 = Color3.new(1, 1, 1), Size = UDim2.fromScale(1, 1) }, square)
		corner(white, 6)
		create("UIGradient", { Transparency = NumberSequence.new(0, 1) }, white)
		local black = create("Frame", { BackgroundColor3 = Color3.new(), Size = UDim2.fromScale(1, 1), ZIndex = 2 }, square)
		corner(black, 6)
		create("UIGradient", { Transparency = NumberSequence.new(1, 0), Rotation = 90 }, black)
		local function knob(parent: Instance): Frame
			local outer = create("Frame", { BackgroundColor3 = Color3.new(1, 1, 1), AnchorPoint = Vector2.new(0.5, 0.5), Size = px(14, 14), ZIndex = 3 }, parent)
			corner(outer, 7)
			create("UIStroke", { Color = Color3.new(), Thickness = 1, Transparency = 0.65 }, outer)
			local inner = create("Frame", { Name = "Inner", BackgroundColor3 = Color3.new(1, 1, 1), Position = px(2, 2), Size = px(10, 10), ZIndex = 3 }, outer)
			corner(inner, 5)
			return outer
		end
		local cursor = knob(square)
		local hue = create("Frame", { BackgroundColor3 = Color3.new(1, 1, 1), Position = px(12, 166), Size = px(188, 10), Active = true }, opened.Frame)
		corner(hue, 5)
		local stops = {}
		for index = 0, 6 do
			table.insert(stops, ColorSequenceKeypoint.new(index / 6, Color3.fromHSV((index / 6) % 1, 1, 1)))
		end
		create("UIGradient", { Color = ColorSequence.new(stops) }, hue)
		local lane = create("Frame", { Position = px(5, 0), Size = UDim2.new(1, -10, 1, 0) }, hue)
		local hueKnob = knob(lane)
		local boxFrame, boxOutline = field(opened.Frame, { Position = px(12, 192), Size = px(188, 32) })
		text(boxFrame, "Hex", 13, MEDIUM, "TextFaint", { Position = px(10, 0), Size = UDim2.new(0, 40, 1, 0) })
		local box = input(boxFrame, { Position = px(50, 0), Size = UDim2.new(1, -60, 1, 0), TextXAlignment = Enum.TextXAlignment.Right })
		local function draw()
			local color = Color3.fromHSV(h, s, v)
			cursor.Position = UDim2.fromScale(s, 1 - v)
			hueKnob.Position = UDim2.fromScale(h, 0.5)
			square.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
			;(cursor :: any).Inner.BackgroundColor3 = color
			;(hueKnob :: any).Inner.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
			if not box:IsFocused() then
				box.Text = "#" .. string.upper(color:ToHex())
			end
		end
		local dragging = false
		redraw = function()
			if not dragging then
				local nh, ns, nv = self.Value:ToHSV()
				if ns > 0 and nv > 0 then
					h = nh
				end
				s, v = ns, nv
			end
			draw()
		end
		local function commit()
			dragging = true
			self:Set(Color3.fromHSV(h, s, v))
			dragging = false
			draw()
		end
		local function pickSquare(position: Vector2)
			local at = (position - square.AbsolutePosition) / square.AbsoluteSize
			s, v = math.clamp(at.X, 0, 1), 1 - math.clamp(at.Y, 0, 1)
			commit()
		end
		draggable(square, function(position)
			pickSquare(position)
			return true
		end, pickSquare)
		local function pickHue(position: Vector2)
			h = math.clamp((position.X - lane.AbsolutePosition.X) / lane.AbsoluteSize.X, 0, 0.9999)
			commit()
		end
		draggable(hue, function(position)
			pickHue(position)
			return true
		end, pickHue)
		box.Focused:Connect(function()
			paint(boxOutline, "Color", "Accent")
		end)
		box.FocusLost:Connect(function()
			paint(boxOutline, "Color", "ControlBorder")
			local ok, color = pcall(Color3.fromHex, box.Text)
			if ok then
				self:Set(color)
			end
			draw()
		end)
		draw()
	end)
	self.Cleanup = function()
		if popover then
			popover.Close()
		end
	end
	self.Save = function(value: Color3)
		return "#" .. value:ToHex()
	end
	self.Load = function(saved: any)
		local ok, color = pcall(Color3.fromHex, saved)
		return if ok then color else self.Value
	end
	return self
end

Elements.Badges = function(context: Context, options: any): any
	requireOptions("Badges", options, "Badges")
	local self, body = baseElement(context, "Badges", options)
	list(body, 8)
	if options.Title then
		titleBlock(self, body, options, 0)
	end
	local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 2 }, body)
	list(holder, 6, { FillDirection = HORIZONTAL, Wraps = true })
	function self.SetBadges(_: any, badges: { any })
		for _, child in holder:GetChildren() do
			if child:IsA("Frame") then
				child:Destroy()
			end
		end
		for index, entry in badges do
			badge(holder, entry.Text, entry.Color, { LayoutOrder = index })
		end
	end
	self:SetBadges(options.Badges)
	return self
end

Elements.Progress = function(context: Context, options: any): any
	requireOptions("Progress", options, "Title")
	local self, body = baseElement(context, "Progress", options)
	list(body, 10)
	local header = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 1 }, body)
	titleBlock(self, header, options, 80)
	local readout = text(header, "", 14, MEDIUM, "TextMuted", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.fromScale(1, 0), Size = px(74, 14), TextXAlignment = Enum.TextXAlignment.Right })
	local track = create("Frame", { BackgroundColor3 = "Track", Size = UDim2.new(1, 0, 0, 4), ClipsDescendants = true, LayoutOrder = 2 }, body)
	corner(track, 2)
	local fill = create("Frame", { BackgroundColor3 = "Accent", Size = UDim2.fromScale(0, 1) }, track)
	corner(fill, 2)
	local format: (number) -> string = options.Format or function(value: number): string
		return `{round(value * 100)}%`
	end
	local shown = animated(0, function(value: number)
		fill.Size = UDim2.fromScale(math.clamp(value, 0, 1), 1)
		readout.Text = format(value)
	end, 12)
	valueCore(self, options, options.Default or 0, function(value)
		return math.clamp(tonumber(value) or 0, 0, 1)
	end, function(value, instant)
		if instant then
			shown.Snap(value)
		else
			shown.To(value)
		end
	end)
	return self
end

Elements.Table = function(context: Context, options: any): any
	requireOptions("Table", options, "Columns")
	local self, body = baseElement(context, "Table", options)
	list(body, 8)
	if options.Title then
		titleBlock(self, body, options, 0)
	end
	local maxVisible: number = options.MaxVisible or 6
	local rowHeight = 34
	local columns: { { Title: string, Weight: number } } = {}
	local total = 0
	for _, column in options.Columns do
		local entry = { Title = if type(column) == "table" then column.Title else column, Weight = if type(column) == "table" then column.Weight or 1 else 1 } :: any
		total += entry.Weight
		table.insert(columns, entry)
	end
	local holder = create("Frame", { Size = UDim2.new(1, 0, 0, rowHeight), LayoutOrder = 2 }, body)
	local head = create("Frame", { Size = UDim2.new(1, 0, 0, 28) }, holder)
	create("Frame", { BackgroundColor3 = "CardBorder", Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1) }, head)
	local scroll = create("ScrollingFrame", {
		Position = px(0, 28),
		Size = UDim2.new(1, 0, 1, -28),
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = "Track",
		CanvasSize = UDim2.new(),
		ScrollingDirection = SCROLL_Y,
	}, holder)
	local empty = text(holder, "Nothing here yet", 13, MEDIUM, "TextFaint", { Position = px(0, 28), Size = UDim2.new(1, 0, 0, rowHeight), TextXAlignment = CENTER })
	local rows: { { any } } = {}
	local sortColumn, ascending = 0, true
	local arrows: { ImageLabel } = {}
	local frames: { Frame } = {}
	local headCells: { any } = {}
	local rowCells: { any } = {}
	local function arrange(cells: { any })
		local width = holder.AbsoluteSize.X
		for _, cell in cells do
			local before = 0
			for index = 1, cell.Column - 1 do
				before += columns[index].Weight
			end
			local left = round(width * before / total)
			local right = round(width * (before + columns[cell.Column].Weight) / total)
			cell.Gui.Position = px(left, 0)
			cell.Gui.Size = UDim2.new(0, math.max(0, right - left - 8), 1, 0)
		end
	end

	local function sortKey(value: any): any
		if type(value) == "table" then
			value = value.Badge or value.Text or ""
		end
		if type(value) == "number" then
			return value
		end
		local digits = string.gsub(tostring(value), "[%$,%%%s]", "")
		return tonumber(digits) or string.lower(tostring(value))
	end
	local function render()
		for _, frame in frames do
			frame:Destroy()
		end
		table.clear(frames)
		table.clear(rowCells)
		local order = {}
		for index in rows do
			table.insert(order, index)
		end
		if sortColumn > 0 then
			table.sort(order, function(a, b)
				local x, y = sortKey(rows[a][sortColumn]), sortKey(rows[b][sortColumn])
				if x == y then
					return a < b
				end
				if type(x) ~= type(y) then
					x, y = tostring(x), tostring(y)
				end
				if ascending then
					return x < y
				end
				return x > y
			end)
		end
		for position, index in order do
			local data = rows[index]
			local line = create("TextButton", { BackgroundColor3 = "Selected", BackgroundTransparency = 1, Position = px(0, (position - 1) * rowHeight), Size = UDim2.new(1, 0, 0, rowHeight) }, scroll)
			if position < #order then
				create("Frame", { BackgroundColor3 = "CardBorder", Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1) }, line)
			end
			for columnIndex in columns do
				local cell = data[columnIndex]
				local gui: GuiObject
				if type(cell) == "table" and cell.Badge then
					gui = create("Frame", { ClipsDescendants = true }, line)
					badge(gui, cell.Badge, cell.Color, { Position = px(0, 7) })
				else
					gui = text(line, tostring(if cell == nil then "" else cell), 13, MEDIUM, if columnIndex == 1 then "Text" else "TextMuted")
				end
				table.insert(rowCells, { Gui = gui, Column = columnIndex })
			end
			hoverable(line, function(hovered)
				motion(line, "BackgroundTransparency", if hovered then 0.75 else 1, 36)
			end)
			line.Activated:Connect(function()
				run(options.OnRowClick, data, index)
			end)
			table.insert(frames, line)
		end
		arrange(rowCells)
		local count = #rows
		empty.Visible = count == 0
		scroll.CanvasSize = px(0, count * rowHeight)
		holder.Size = UDim2.new(1, 0, 0, 28 + math.clamp(count, 1, maxVisible) * rowHeight)
	end
	for index, column in columns do
		local button = create("TextButton", {}, head)
		table.insert(headCells, { Gui = button, Column = index })
		list(button, 4, { FillDirection = HORIZONTAL, VerticalAlignment = MIDDLE })
		local label = text(button, column.Title, 12, MEDIUM, "TextFaint", { AutomaticSize = AUTO_X, Size = px(0, 12), LayoutOrder = 1, TextTruncate = NO_TRUNCATE })
		arrows[index] = icon(button, "chevron-down", 12, "TextFaint", { ImageTransparency = 1, LayoutOrder = 2 })
		hoverable(button, function(hovered)
			paint(label, "TextColor3", if hovered then "TextSoft" else "TextFaint")
		end)
		button.Activated:Connect(function()
			if sortColumn == index then
				ascending = not ascending
			else
				sortColumn, ascending = index, true
				arrows[index].Rotation = 180
			end
			for arrowIndex, arrow in arrows do
				motion(arrow, "ImageTransparency", if arrowIndex == sortColumn then 0 else 1, 34)
			end
			motion(arrows[index], "Rotation", if ascending then 180 else 0, 30)
			render()
		end)
	end
	arrange(headCells)
	holder:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		arrange(headCells)
		arrange(rowCells)
	end)
	function self.SetRows(_: any, value: { { any } })
		rows = table.clone(value)
		render()
	end
	function self.AddRow(_: any, value: { any })
		table.insert(rows, value)
		render()
	end
	self:SetRows(options.Rows or {})
	return self
end

local function niceScale(value: number, lines: number): (number, number)
	if value <= 0 then
		return 1, 1
	end
	local raw = value / lines
	local power = 10 ^ math.floor(math.log10(raw))
	local step = 10 * power
	for _, multiple in { 1, 2, 2.5, 5 } do
		if raw <= multiple * power * 1.0001 then
			step = multiple * power
			break
		end
	end
	local count = math.ceil(value / step - 0.0001)
	return step * count, count
end

Elements.Chart = function(context: Context, options: any): any
	requireOptions("Chart", options)
	local self, body = baseElement(context, "Chart", options)
	list(body, 12)
	if options.Title then
		titleBlock(self, body, options, 0)
	end
	local format: (number) -> string = options.Format or compact
	local isLine = options.Type == "Line"
	local height: number = options.Height or 150
	local holder = create("Frame", { Size = UDim2.new(1, 0, 0, height), LayoutOrder = 2 }, body)
	local plot = create("Frame", { Position = px(38, 6), Size = UDim2.new(1, -38, 1, -28), Active = true }, holder)
	local clip = create("Frame", { Size = UDim2.fromScale(1, 1), ClipsDescendants = not isLine, ZIndex = 2 }, plot)
	local grid: { { Line: Frame, Label: TextLabel } } = {}
	local gridCount = 1
	local function layoutGrid()
		local tall = plot.AbsoluteSize.Y
		for index, entry in grid do
			local used = index <= gridCount + 1
			entry.Line.Visible = used
			entry.Label.Visible = used
			if used then
				local y = round(tall * (index - 1) / gridCount)
				entry.Line.Position = px(0, y)
				entry.Label.Position = px(-38, y - 6)
			end
		end
	end
	local path: any = nil
	local dot: Frame? = nil
	if isLine then
		path = create("Path2D", { Color3 = "Accent", Thickness = 2 }, clip)
		dot = create("Frame", { BackgroundColor3 = "Accent", AnchorPoint = Vector2.new(0.5, 0.5), Size = px(10, 10), Visible = false, ZIndex = 3 }, plot)
		corner(dot :: Frame, 5)
		create("UIStroke", { Color = "Card", Thickness = 2 }, dot)
	end

	local points: { { Label: string?, Value: number } } = {}
	local from: { number } = {}
	local shown: { number } = {}
	local maximum, shownMaximum, fromMaximum = 1, 1, 1
	local bars: { Frame } = {}
	local labels: { TextLabel } = {}
	local hovered = 0

	local function normalize(data: { any })
		points = {}
		for _, entry in data do
			if type(entry) == "table" then
				table.insert(points, { Label = entry.Label, Value = tonumber(entry.Value) or 0 })
			else
				table.insert(points, { Value = tonumber(entry) or 0 })
			end
		end
	end
	local function layoutBars()
		local width, tall = clip.AbsoluteSize.X, clip.AbsoluteSize.Y
		local slot = width / math.max(1, #points)
		local barWidth = math.max(1, math.min(28, math.floor(slot * 0.78)))
		for index, bar in bars do
			local amount = math.clamp(shown[index] / shownMaximum, 0, 1)
			local tallness = if amount > 0 then math.max(2, round(tall * amount)) else 0
			bar.Position = px(round((index - 1) * slot + (slot - barWidth) / 2), tall - tallness)
			bar.Size = px(barWidth, tallness + 6)
			bar.Visible = tallness > 0
		end
	end
	local function layoutLine()
		if not path then
			return
		end
		local count = #points
		if count < 2 then
			path:SetControlPoints({})
			return
		end
		local slopes = table.create(count, 0)
		local dx = 1 / (count - 1)
		local ys = table.create(count, 0)
		for index = 1, count do
			ys[index] = 1 - math.clamp(shown[index] / shownMaximum, 0, 1)
		end
		for index = 2, count - 1 do
			local before, after = ys[index] - ys[index - 1], ys[index + 1] - ys[index]
			if before * after > 0 then
				slopes[index] = 2 * before * after / (before + after)
			end
		end
		local control = table.create(count)
		for index = 1, count do
			local tangent = UDim2.fromScale(dx / 3, slopes[index] / 3)
			local back = UDim2.fromScale(-dx / 3, -slopes[index] / 3)
			control[index] = Path2DControlPoint.new(UDim2.fromScale((index - 1) * dx, ys[index]), back, tangent)
		end
		path:SetControlPoints(control)
	end
	local function draw()
		if isLine then
			layoutLine()
		else
			layoutBars()
		end
	end
	local function drawLabels()
		local count = #points
		local width = plot.AbsoluteSize.X
		local named = count > 0 and points[1].Label ~= nil
		local every = math.max(1, math.ceil(count / math.max(1, math.floor(width / 52))))
		for index = 1, math.max(count, #labels) do
			local label = labels[index]
			local use = named and index <= count and (index - 1) % every == 0
			if use then
				if not label then
					label = text(plot, "", 11, MEDIUM, "TextFaint", { AnchorPoint = Vector2.new(0.5, 0), Size = px(52, 12), TextXAlignment = CENTER })
					labels[index] = label
				end
				label.Text = points[index].Label or ""
				local at = if isLine then (index - 1) / math.max(1, count - 1) else (index - 0.5) / count
				local pixel = round(at * width)
				label.TextXAlignment = CENTER
				label.AnchorPoint = Vector2.new(0.5, 0)
				if isLine and index == 1 then
					label.TextXAlignment = Enum.TextXAlignment.Left
					label.AnchorPoint = Vector2.zero
				elseif isLine and pixel > width - 20 then
					label.TextXAlignment = Enum.TextXAlignment.Right
					label.AnchorPoint = Vector2.new(1, 0)
				end
				label.Position = UDim2.new(0, pixel, 1, 10)
				label.Visible = true
			elseif label then
				label.Visible = false
			end
		end
	end
	local progress = animated(1, function(alpha: number)
		shownMaximum = fromMaximum + (maximum - fromMaximum) * alpha
		for index, point in points do
			shown[index] = from[index] + (point.Value - from[index]) * alpha
		end
		draw()
	end, 11)

	local function hide()
		hovered = 0
		if dot then
			dot.Visible = false
		end
		for _, bar in bars do
			motion(bar, "BackgroundTransparency", 0, 30)
		end
	end
	local tip = create("Frame", { BackgroundColor3 = "Rail", Size = px(60, 40), ZIndex = 6 }, plot)
	corner(tip, 6)
	stroke(tip, "PopupBorder")
	local tipTitle = text(tip, "", 11, MEDIUM, "TextMuted", { Position = px(9, 7), Size = UDim2.new(1, -18, 0, 12), TextTruncate = NO_TRUNCATE })
	local tipValue = text(tip, "", 13, SEMIBOLD, "Text", { Position = px(9, 20), Size = UDim2.new(1, -18, 0, 14), TextTruncate = NO_TRUNCATE })
	local tipShow = presence(tip, plot, 0, 4, 34)

	local function hover(x: number)
		local count = #points
		local width = plot.AbsoluteSize.X
		if count == 0 or width <= 0 then
			return
		end
		local at = math.clamp((x - plot.AbsolutePosition.X) / width, 0, 0.9999)
		local index = if isLine then round(at * (count - 1)) + 1 else math.floor(at * count) + 1
		if index == hovered then
			return
		end
		hovered = index
		local point = points[index]
		local center = if isLine then (index - 1) / math.max(1, count - 1) else (index - 0.5) / count
		local level = 1 - math.clamp(point.Value / maximum, 0, 1)
		tipTitle.Text = point.Label or `#{index}`
		tipValue.Text = format(point.Value)
		local size = math.max(tipTitle.TextBounds.X, tipValue.TextBounds.X, 24) + 20
		local tall = plot.AbsoluteSize.Y
		local left = math.clamp(round(center * width - size / 2), 0, math.max(0, width - size))
		local top = round(level * tall) - 50
		if top < -6 then
			top = math.max(-6, round(level * tall) - 6)
			local reach = if isLine then 12 else width / count / 2 + 6
			left = round(center * width + reach)
			if left + size > width then
				left = round(center * width - reach - size)
			end
		end
		local target = px(left, top)
		tip.Size = px(size, 40)
		if tipShow.Open then
			motion(tip, "Position", target, 34)
		else
			stopMotion(tip, "Position")
			tip.Position = target
			tipShow.Show()
		end
		if dot then
			dot.Position = UDim2.fromScale(center, level)
			dot.Visible = true
		end
		for barIndex, bar in bars do
			motion(bar, "BackgroundTransparency", if barIndex == index then 0 else 0.55, 34)
		end
	end
	plot.InputChanged:Connect(function(event)
		if event.UserInputType == Enum.UserInputType.MouseMovement then
			hover(event.Position.X)
		end
	end)
	plot.InputBegan:Connect(function(event)
		if event.UserInputType == Enum.UserInputType.Touch then
			hover(event.Position.X)
		end
	end)
	plot.MouseLeave:Connect(function()
		tipShow.Hide()
		hide()
	end)

	function self.Set(_: any, data: { any })
		normalize(data)
		local highest = 0
		local previous = table.clone(shown)
		table.clear(shown)
		for index, point in points do
			highest = math.max(highest, point.Value)
			from[index] = previous[index] or 0
			shown[index] = from[index]
		end
		fromMaximum = shownMaximum
		maximum, gridCount = niceScale(highest, math.clamp(height // 34, 2, 5))
		if #previous == 0 then
			fromMaximum = maximum
		end
		for index = 1, gridCount + 1 do
			local entry = grid[index]
			if not entry then
				entry = {
					Line = create("Frame", { BackgroundColor3 = "CardBorder", Size = UDim2.new(1, 0, 0, 1) }, plot),
					Label = text(plot, "", 11, MEDIUM, "TextFaint", { Size = px(34, 12) }),
				}
				grid[index] = entry
			end
			entry.Label.Text = format(maximum * (gridCount + 1 - index) / gridCount)
		end
		layoutGrid()
		if not isLine then
			while #bars < #points do
				local bar = create("Frame", { BackgroundColor3 = "Accent" }, clip)
				corner(bar, 3)
				table.insert(bars, bar)
			end
			while #bars > #points do
				(table.remove(bars) :: Frame):Destroy()
			end
		end
		drawLabels()
		if hovered > 0 then
			tipShow.Hide()
			hide()
		end
		progress.Snap(0)
		progress.To(1)
	end
	function self.Push(_: any, point: any, limit: number?)
		local data: { any } = table.clone(points)
		table.insert(data, point)
		local cap = limit or math.max(#points, 2)
		while #data > cap do
			table.remove(data, 1)
			table.remove(shown, 1)
		end
		if shown[#data - 1] ~= nil and shown[#data] == nil then
			shown[#data] = shown[#data - 1]
		end
		self:Set(data)
	end
	plot:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		layoutGrid()
		drawLabels()
		draw()
	end)
	self:Set(options.Data or {})
	return self
end

Elements.Board = function(context: Context, options: any): any
	requireOptions("Board", options, "Columns")
	local self, body = baseElement(context, "Board", options)
	list(body, 10)
	if options.Title then
		titleBlock(self, body, options, 0)
	end
	local height: number = options.Height or 280
	local scroll = create("ScrollingFrame", {
		Size = UDim2.new(1, 0, 0, height),
		LayoutOrder = 2,
		ScrollingDirection = Enum.ScrollingDirection.X,
		AutomaticCanvasSize = AUTO_X,
		CanvasSize = UDim2.new(),
		ScrollBarThickness = 3,
		ScrollBarImageColor3 = "Track",
	}, body)
	list(scroll, 10, { FillDirection = HORIZONTAL })
	local lanes: { [string]: { Holder: ScrollingFrame, Count: TextLabel } } = {}
	local placed: { [any]: { Frame: GuiObject, Column: string } } = {}
	local function recount()
		for name, lane in lanes do
			local total = 0
			for _, entry in placed do
				if entry.Column == name then
					total += 1
				end
			end
			lane.Count.Text = tostring(total)
		end
	end
	local serial = 0
	function self.AddCard(_: any, column: string, card: any)
		local lane = lanes[column]
		if not lane then
			error(`Board has no column named "{column}"`, 2)
		end
		if placed[card] then
			self:RemoveCard(card)
		end
		serial += 1
		local frame = create("TextButton", { BackgroundColor3 = "Card", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = serial }, lane.Holder)
		corner(frame, 8)
		local outline = stroke(frame, "CardBorder")
		padding(frame, 10, 10, 10, 10)
		list(frame, 8)
		if card.Tags and #card.Tags > 0 then
			local tags = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = 1 }, frame)
			list(tags, 6, { FillDirection = HORIZONTAL, Wraps = true })
			for index, tag in card.Tags do
				badge(tags, tag.Text, tag.Color, { LayoutOrder = index })
			end
		end
		text(frame, card.Title, 13, MEDIUM, "Text", { Size = UDim2.new(1, 0, 0, 13), AutomaticSize = AUTO_Y, TextWrapped = true, LineHeight = 15 / 13, TextTruncate = NO_TRUNCATE, LayoutOrder = 2 })
		hoverable(frame, function(hovered)
			paint(outline, "Color", if hovered then "TextFaint" else "CardBorder")
		end)
		frame.Activated:Connect(function()
			local entry = placed[card]
			run(options.OnCardClick, card, if entry then entry.Column else column)
		end)
		placed[card] = { Frame = frame, Column = column }
		recount()
	end
	function self.RemoveCard(_: any, card: any)
		local entry = placed[card]
		if entry then
			entry.Frame:Destroy()
			placed[card] = nil
			recount()
		end
	end
	function self.MoveCard(_: any, card: any, column: string)
		self:AddCard(column, card)
	end
	local laneFrames: { Frame } = {}
	for index, column in options.Columns do
		local lane = create("Frame", { BackgroundColor3 = "Rail", Size = UDim2.new(0, 196, 1, -8), LayoutOrder = index }, scroll)
		corner(lane, 10)
		text(lane, column.Title, 13, SEMIBOLD, "Text", { Position = px(12, 0), Size = UDim2.new(1, -60, 0, 38) })
		local count = text(lane, "0", 12, MEDIUM, "TextFaint", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 0), Size = px(40, 38), TextXAlignment = Enum.TextXAlignment.Right })
		local holder = create("ScrollingFrame", {
			Position = px(8, 38),
			Size = UDim2.new(1, -16, 1, -46),
			AutomaticCanvasSize = AUTO_Y,
			CanvasSize = UDim2.new(),
			ScrollBarThickness = 0,
			ScrollingDirection = SCROLL_Y,
		}, lane)
		list(holder, 6)
		lanes[column.Title] = { Holder = holder, Count = count }
		table.insert(laneFrames, lane)
		for _, card in column.Cards or {} do
			self:AddCard(column.Title, card)
		end
	end
	local function arrange()
		local count = #laneFrames
		local width = math.max(180, math.floor((scroll.AbsoluteSize.X - 10 * (count - 1)) / math.max(1, count)))
		for _, lane in laneFrames do
			lane.Size = UDim2.new(0, width, 1, -8)
		end
	end
	scroll:GetPropertyChangedSignal("AbsoluteSize"):Connect(arrange)
	arrange()
	return self
end

Elements.Code = function(context: Context, options: any): any
	requireOptions("Code", options, "Text")
	local self, body = baseElement(context, "Code", options)
	local frame = create("Frame", { BackgroundColor3 = "Rail", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, body)
	corner(frame, 8)
	stroke(frame, "CardBorder")
	padding(frame, 12, 10, 12, 10)
	local box = input(frame, {
		Size = UDim2.new(1, 0, 0, 13),
		AutomaticSize = AUTO_Y,
		FontFace = Font.new(MONO, REGULAR),
		TextSize = 13,
		LineHeight = 16 / 13,
		TextEditable = false,
		MultiLine = true,
		TextWrapped = true,
		TextYAlignment = Enum.TextYAlignment.Top,
		Text = options.Text,
	})
	function self.SetText(_: any, value: string)
		box.Text = value
	end
	return self
end

Elements.Image = function(context: Context, options: any): any
	requireOptions("Image", options, "Image")
	local self, body = baseElement(context, "Image", options)
	local image = create("ImageLabel", {
		BackgroundColor3 = "Control",
		Image = if tonumber(options.Image) then "rbxassetid://" .. options.Image else options.Image,
		ScaleType = if options.Fit then Enum.ScaleType.Fit else Enum.ScaleType.Crop,
		Size = UDim2.new(1, 0, 0, options.Height or 140),
	}, body)
	corner(image, 8)
	function self.SetImage(_: any, value: string)
		image.Image = if tonumber(value) then "rbxassetid://" .. value else value
	end
	return self
end

Elements.User = function(context: Context, options: any): any
	requireOptions("User", options, "UserId")
	local self, body = baseElement(context, "User", options)
	local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 36) }, body)
	local avatar = create("ImageLabel", { BackgroundColor3 = "Control", Image = `rbxthumb://type=AvatarHeadShot&id={options.UserId}&w=150&h=150`, Size = px(36, 36) }, holder)
	corner(avatar, 10)
	local described = options.Description ~= nil and options.Description ~= ""
	self.TitleLabel = text(holder, options.Title or "", 14, MEDIUM, "Text", { Position = px(48, if described then 3 else 11), Size = UDim2.new(1, -140, 0, 14) })
	self.DescriptionLabel = text(holder, options.Description or "", 12, REGULAR, "TextMuted", { Position = px(48, 21), Size = UDim2.new(1, -140, 0, 12), Visible = described })
	if options.Badge then
		badge(holder, options.Badge.Text, options.Badge.Color, { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 8) })
	end
	if not options.Title then
		task.spawn(function()
			local ok, name = pcall(Players.GetNameFromUserIdAsync, Players, options.UserId)
			if ok and not self.Destroyed then
				self:SetTitle(name)
			end
		end)
	end
	return self
end

local attachContainer: any = nil

Elements.Accordion = function(context: Context, options: any): any
	requireOptions("Accordion", options, "Title")
	local self, body = baseElement(context, "Accordion", options)
	list(body, 0)
	local header = create("TextButton", { Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 1 }, body)
	if options.Icon then
		icon(header, options.Icon, 14, "TextMuted", { Position = px(0, 5) })
	end
	self.TitleLabel = text(header, options.Title, 14, MEDIUM, "Text", { Position = px(if options.Icon then 22 else 0, 0), Size = UDim2.new(1, -44, 1, 0) })
	local chevron = icon(header, "chevron-down", 14, "TextMuted", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 5) })
	local wrap = create("Frame", { Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2 }, body)
	local inner = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, wrap)
	padding(inner, 12, 4, 0, 0)
	create("Frame", { BackgroundColor3 = "CardBorder", Position = px(0, 8), Size = UDim2.new(0, 1, 1, -12) }, wrap)
	local content = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, inner)
	list(content, 0)
	local fold = collapse(wrap, inner, options.Open == true)
	chevron.Rotation = if options.Open then 180 else 0
	function self.SetOpen(_: any, open: boolean)
		fold.Set(open)
		motion(chevron, "Rotation", if open then 180 else 0, 26)
	end
	hoverable(header, function(hovered)
		paint(chevron, "ImageColor3", if hovered then "Text" else "TextMuted")
	end)
	header.Activated:Connect(function()
		self:SetOpen(not fold.Open)
	end)
	local childContext: Context = { Window = context.Window, Page = context.Page, Holder = content, Order = 0, Section = context.Section, Parent = self }
	attachContainer(self, childContext)
	self.Reveal = function()
		if context.Parent then
			context.Parent.Reveal()
		end
		self:SetOpen(true)
	end
	self.Cleanup = function()
		context.Window.UnregisterChildren(self)
	end
	return self
end

attachContainer = function(target: any, context: Context)
	for name, build in Elements do
		target["Add" .. name] = function(_: any, options: any): any
			return build(context, options)
		end
	end
end

local toasts: { { Frame: Frame, Y: Animated, Height: number } } = {}

local toastCorner = "Bottom right"

local function toastStart(height: number): number
	if string.sub(toastCorner, 1, 3) == "Top" then
		return 64
	end
	return getLayers().Toasts.AbsoluteSize.Y - 20 - height
end

local function toastX(width: number): number
	if string.sub(toastCorner, -4) == "left" then
		return 20
	end
	return round(getLayers().Toasts.AbsoluteSize.X) - width - 20
end

local function layoutToasts()
	local fromTop = string.sub(toastCorner, 1, 3) == "Top"
	local at = if fromTop then 64 else getLayers().Toasts.AbsoluteSize.Y - 20
	for index = #toasts, 1, -1 do
		local entry = toasts[index]
		if fromTop then
			entry.Y.To(at)
			at += entry.Height + 10
		else
			at -= entry.Height
			entry.Y.To(at)
			at -= 10
		end
	end
end

local toastStyles: { [string]: { string } } = {
	Info = { "info", "TextSoft" },
	Success = { "circle-check", "Success" },
	Warning = { "triangle-alert", "Warning" },
	Error = { "circle-x", "Danger" },
}

local Library = { Version = "1.4.2" } :: any
local windows: { any } = {}

function Library.Notify(_: any, options: any): any
	if type(options) == "string" then
		options = { Title = options }
	end
	local host = getLayers().Toasts
	local style = toastStyles[options.Type or "Info"] or toastStyles.Info
	local width = math.min(320, host.AbsoluteSize.X - 32)
	local frame = create("Frame", { BackgroundColor3 = "Popup", Size = px(width, 0), AutomaticSize = AUTO_Y, Active = true }, host)
	corner(frame, 10)
	stroke(frame, "PopupBorder")
	icon(frame, options.Icon or style[1], 16, style[2], { Position = px(14, 13) })
	local content = create("Frame", { Position = px(40, 0), Size = UDim2.new(1, -76, 0, 0), AutomaticSize = AUTO_Y }, frame)
	padding(content, 0, 14, 0, 14)
	list(content, 6)
	text(content, options.Title or "", 14, MEDIUM, "Text", { Size = UDim2.new(1, 0, 0, 14), AutomaticSize = AUTO_Y, TextWrapped = true, TextTruncate = NO_TRUNCATE, LayoutOrder = 1 })
	if options.Description then
		text(content, options.Description, 13, REGULAR, "TextMuted", { Size = UDim2.new(1, 0, 0, 13), AutomaticSize = AUTO_Y, TextWrapped = true, TextTruncate = NO_TRUNCATE, LineHeight = 16 / 13, LayoutOrder = 2 })
	end
	local entry: any = { Frame = frame, Height = 0 }
	local show = presence(frame, host, if string.sub(toastCorner, -4) == "left" then -24 else 24, 0, 24)
	local closed = false
	local handle = {}
	function handle.Close(_: any)
		if closed then
			return
		end
		closed = true
		local index = table.find(toasts, entry)
		if index then
			table.remove(toasts, index)
		end
		show.Hide(function()
			frame:Destroy()
		end)
		layoutToasts()
	end
	if options.Action then
		local spacer = create("Frame", { Size = UDim2.new(1, 0, 0, 34), LayoutOrder = 3 }, content)
		local titleWidth = measure(options.Action.Title, 14, MEDIUM) + 28
		makeButton(spacer, {
			Title = options.Action.Title,
			Callback = function()
				run(options.Action.Callback)
				handle:Close()
			end,
		}, { Size = px(titleWidth, 28), Position = px(0, 6) })
	end
	local close = create("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 6), Size = px(30, 30) }, frame)
	local cross = icon(close, "x", 14, "TextFaint", { Position = px(8, 8) })
	hoverable(close, function(hovered)
		paint(cross, "ImageColor3", if hovered then "Text" else "TextFaint")
	end)
	close.Activated:Connect(function()
		handle:Close()
	end)

	entry.Y = animated(host.AbsoluteSize.Y - 80, function(y: number)
		frame.Position = px(toastX(width), round(y))
	end, 22, 0.95)
	table.insert(toasts, entry)
	show.Show()
	entry.Height = frame.AbsoluteSize.Y
	entry.Y.Snap(toastStart(entry.Height))
	layoutToasts()
	frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		if closed or frame.AbsoluteSize.Y == entry.Height then
			return
		end
		local first = entry.Height == 0
		entry.Height = frame.AbsoluteSize.Y
		if first then
			entry.Y.Snap(toastStart(entry.Height))
		end
		layoutToasts()
	end)
	while #toasts > 5 do
		local oldest: any = toasts[1]
		oldest.Handle:Close()
	end
	entry.Handle = handle

	local duration = options.Duration or 5
	if duration > 0 then
		task.spawn(function()
			local remaining = duration
			local hovering = false
			frame.MouseEnter:Connect(function()
				hovering = true
			end)
			frame.MouseLeave:Connect(function()
				hovering = false
			end)
			while remaining > 0 and not closed do
				local delta = task.wait(0.1)
				if not hovering then
					remaining -= delta
				end
			end
			handle:Close()
		end)
	end
	return handle
end

function Library.SetNotifyCorner(_: any, corner: string)
	if not table.find({ "Top left", "Top right", "Bottom left", "Bottom right" }, corner) then
		error(`Unknown corner "{corner}"`, 2)
	end
	toastCorner = corner
	local pending = table.clone(toasts)
	for _, entry in pending do
		(entry :: any).Handle:Close()
	end
end

function Library.ContextMenu(_: any, items: { MenuItem }, position: Vector2?)
	local at = position
	if not at then
		local host = getLayers().Popups
		at = UserInputService:GetMouseLocation() + host.AbsolutePosition
	end
	openMenu(items, at :: Vector2)
end

function Library.SetTheme(_: any, value: string | { [string]: Color3 })
	local source: { [string]: Color3 }
	if type(value) == "string" then
		local preset = Themes[value]
		if not preset then
			error(`Unknown theme "{value}"`, 2)
		end
		source = table.clone(preset)
		source.Accent = theme.Accent
		source.AccentText = theme.AccentText
	else
		source = value
	end
	for name, color in source do
		if theme[name] == nil then
			error(`Unknown theme color "{name}"`, 2)
		end
		theme[name] = color
	end
	if type(value) == "table" and value.Accent and not value.AccentText then
		theme.AccentText = contrast(value.Accent :: any)
	end
	refreshTheme()
	for _, window in windows do
		window.Changed()
	end
end

function Library.SetAccent(_: any, color: Color3)
	theme.Accent = color
	theme.AccentText = contrast(color)
	refreshTheme()
	for _, window in windows do
		window.Changed()
	end
end

function Library.AddIcon(_: any, name: string, image: string, offset: Vector2?, size: Vector2?)
	CustomIcons[name] = { Image = if tonumber(image) then "rbxassetid://" .. image else image, Offset = offset or Vector2.zero, Size = size or Vector2.zero }
end

function Library.GetIcons(_: any): { string }
	local names = {}
	for name in Icons do
		table.insert(names, name)
	end
	for name in CustomIcons do
		table.insert(names, name)
	end
	table.sort(names)
	return names
end

local CONFIG_VERSION = 1

local function cleanName(value: any): (string?, string?)
	if type(value) ~= "string" then
		return nil, "The name has to be text"
	end
	local name = string.match(value, "^%s*(.-)%s*$") or ""
	if name == "" then
		return nil, "Enter a name first"
	elseif #name > 40 then
		return nil, "Use at most 40 characters"
	elseif string.find(name, "[^%w _%-]") then
		return nil, "Use only letters, numbers, spaces, - and _"
	end
	return name, nil
end

local SIDEBAR_WIDE = 184
local SIDEBAR_SLIM = 56

local function welcomeContent(parent: Instance, options: any): (Frame, ImageLabel, TextLabel, TextLabel)
	local player = Players.LocalPlayer
	local holder = create("Frame", { Name = "Welcome", Size = UDim2.new(1, 0, 0, 80) }, parent)
	local avatar = create("ImageLabel", { BackgroundColor3 = "Control", Position = px(20, 20), Size = px(40, 40), Image = if player then `rbxthumb://type=AvatarHeadShot&id={math.max(1, player.UserId)}&w=150&h=150` else "" }, holder)
	corner(avatar, 12)
	local title = text(holder, options.Title or `Welcome, {if player then player.DisplayName else "Player"}`, 16, SEMIBOLD, "Text", { Position = px(74, 22), Size = UDim2.new(1, -94, 0, 16) })
	local description = text(holder, options.Description or "Good to have you here", 13, MEDIUM, "TextMuted", { Position = px(74, 44), Size = UDim2.new(1, -94, 0, 13) })
	return holder, avatar, title, description
end

local function makeSection(window: any, page: any, options: any, holder: Frame, order: number): any
	local wrap = create("Frame", { Name = "Section", LayoutOrder = order, Size = UDim2.new(1, 0, 0, 0) }, holder)
	local outer = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, wrap)
	padding(outer, 0, 0, 0, 12)
	local visible = collapse(wrap, outer, true)
	local card = create("Frame", { BackgroundColor3 = "Card", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, outer)
	corner(card, 10)
	stroke(card, "CardBorder")
	padding(card, 16, 0, 16, 0)
	list(card, 0)
	local self: any = {}
	local titleLabel: TextLabel? = nil
	local fold: Collapse
	local chevron: ImageLabel? = nil
	local hasHeader = options.Title ~= nil and options.Title ~= ""
	if hasHeader then
		local header = create("TextButton", { Size = UDim2.new(1, 0, 0, if options.Description then 58 else 44), LayoutOrder = 1 }, card)
		local line = create("Frame", { Position = px(0, if options.Description then 14 else 12), Size = UDim2.new(1, -24, 0, 20) }, header)
		list(line, 8, { FillDirection = HORIZONTAL, VerticalAlignment = MIDDLE })
		titleLabel = text(line, options.Title, 14, SEMIBOLD, "Text", { AutomaticSize = AUTO_X, Size = px(0, 14), TextTruncate = NO_TRUNCATE })
		if options.Badge then
			badge(line, options.Badge, "Gray")
		end
		if options.Description then
			text(header, options.Description, 12, REGULAR, "TextMuted", { Position = px(0, 38), Size = UDim2.new(1, -24, 0, 12) })
		end
		if options.Collapsible then
			chevron = icon(header, "chevron-down", 14, "TextMuted", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 15), Rotation = if options.Open == false then 0 else 180 })
			hoverable(header, function(hovered)
				paint(chevron :: ImageLabel, "ImageColor3", if hovered then "Text" else "TextMuted")
			end)
			header.Activated:Connect(function()
				self:SetOpen(not fold.Open)
			end)
		end
	end
	local clip = create("Frame", { Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2 }, card)
	local content = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, clip)
	padding(content, 0, if hasHeader then 0 else 10, 0, 10)
	list(content, 0)
	fold = collapse(clip, content, options.Open ~= false)
	function self.SetOpen(_: any, open: boolean)
		fold.Set(open)
		if chevron then
			motion(chevron, "Rotation", if open then 180 else 0, 26)
		end
	end
	function self.SetTitle(_: any, value: string)
		if titleLabel then
			titleLabel.Text = value
		end
	end
	function self.SetVisible(_: any, value: boolean)
		visible.Set(value)
	end
	local context: Context = { Window = window, Page = page, Holder = content, Order = 0, Section = self, Parent = nil }
	attachContainer(self, context)
	function self.Destroy(_: any)
		window.UnregisterContext(self)
		wrap:Destroy()
	end
	return self
end

local function makeStats(page: any, stats: { any }, holder: Frame, order: number): { any }
	local wrap = create("Frame", { Name = "Stats", LayoutOrder = order, Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, holder)
	padding(wrap, 0, 0, 0, 12)
	local grid = create("Frame", { Size = UDim2.new(1, 0, 0, 88) }, wrap)
	local cards: { GuiObject } = {}
	local handles = {}
	for index, options in stats do
		local card = create("Frame", { BackgroundColor3 = "Card" }, grid)
		corner(card, 10)
		stroke(card, "CardBorder")
		text(card, options.Title, 13, MEDIUM, "TextMuted", { Position = px(16, 13), Size = UDim2.new(1, -52, 0, 14) })
		if options.Icon then
			icon(card, options.Icon, 14, "TextFaint", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -16, 0, 13) })
		end
		local label = text(card, "", 22, SEMIBOLD, "Text", { Position = px(16, 32), Size = UDim2.new(1, -32, 0, 22) })
		local line = create("Frame", { Position = px(16, 62), Size = UDim2.new(1, -32, 0, 14), ClipsDescendants = true }, card)
		list(line, 5, { FillDirection = HORIZONTAL, VerticalAlignment = MIDDLE })
		local arrow = icon(line, "trending-up", 14, "Success", { LayoutOrder = 1, Visible = false })
		local change = text(line, "", 12, MEDIUM, "Success", { AutomaticSize = AUTO_X, Size = px(0, 12), LayoutOrder = 2, Visible = false, TextTruncate = NO_TRUNCATE })
		local caption = text(line, options.Caption or "", 12, MEDIUM, "TextMuted", { AutomaticSize = AUTO_X, Size = px(0, 12), LayoutOrder = 3, TextTruncate = NO_TRUNCATE })
		local format: (number) -> string = options.Format or function(value: number): string
			return commas(value)
		end
		local handle: any = { Value = options.Value }
		local whole = true
		local counter = animated(0, function(value: number)
			label.Text = format(if whole then round(value) else math.floor(value * 100 + 0.5) / 100)
		end, 9)
		local function setChange(amount: number?)
			if amount == nil then
				return
			end
			local positive = amount >= 0
			arrow.Visible = true
			change.Visible = true
			setIcon(arrow, if positive then "trending-up" else "trending-down")
			paint(arrow, "ImageColor3", if positive then "Success" else "Danger")
			paint(change, "TextColor3", if positive then "Success" else "Danger")
			change.Text = `{math.abs(amount)}%`
		end
		function handle.Set(_: any, value: any, amount: number?)
			handle.Value = value
			if type(value) == "number" then
				whole = value % 1 == 0
				counter.To(value)
			else
				stopMotion(counter, "Value")
				label.Text = tostring(value)
			end
			setChange(amount)
		end
		function handle.SetCaption(_: any, value: string)
			caption.Text = value
		end
		handle:Set(options.Value, options.Change)
		if options.Tooltip then
			attachTooltip(card, function()
				return options.Tooltip
			end)
		end
		cards[index] = card
		handles[index] = handle
	end
	distribute(grid, cards, 12, function(width)
		return math.max(1, (width + 12) // 162)
	end, 88)
	return handles
end

function Library.CreateWindow(_: any, options: any): any
	if type(options) ~= "table" then
		error("CreateWindow expects a table of options", 2)
	end
	if options.Parent then
		preferredParent = options.Parent
	end
	if options.Theme then
		Library:SetTheme(options.Theme)
	end
	if options.Accent then
		Library:SetAccent(options.Accent)
	end
	local host = getLayers().Windows
	local connections: { RBXScriptConnection } = {}
	local self: any = { Flags = {} }
	local size: Vector2 = options.Size or Vector2.new(820, 540)
	local minimum: Vector2 = options.MinSize or Vector2.new(460, 320)
	local toggleKey: Enum.KeyCode = options.ToggleKey or Enum.KeyCode.RightShift
	local tabs: { any } = {}
	local current: any = nil
	local registry: { { Element: any, Context: any } } = {}
	local destroyed = false

	local root = create("Frame", { Name = options.Title or "Window", BackgroundColor3 = "Background", Active = true, Size = px(size.X, size.Y) }, host)
	corner(root, 12)
	local modal = create("TextButton", { Name = "Modal", Size = px(0, 0), Modal = options.UnlockMouse ~= false }, root)
	local border = create("Frame", { Name = "Border", Size = UDim2.fromScale(1, 1), ZIndex = 50 }, root)
	corner(border, 12)
	stroke(border, "Divider")
	local show = presence(root, host, 0, 14, 24)

	local sidebar = create("Frame", { Name = "Sidebar", BackgroundColor3 = "Rail", Size = UDim2.new(0, SIDEBAR_WIDE, 1, 0), ClipsDescendants = true }, root)
	local sideCorner = corner(sidebar, 12)
	pcall(function()
		(sideCorner :: any).TopRightRadius = UDim.new(0, 0);
		(sideCorner :: any).BottomRightRadius = UDim.new(0, 0)
	end)
	create("Frame", { BackgroundColor3 = "Divider", Position = UDim2.new(1, -1, 0, 0), Size = UDim2.new(0, 1, 1, 0), ZIndex = 3 }, sidebar)
	local main = create("Frame", { Name = "Main", Position = px(SIDEBAR_WIDE, 0), Size = UDim2.new(1, -SIDEBAR_WIDE, 1, 0) }, root)

	local sideHeader = create("Frame", { Name = "Header", Size = UDim2.new(1, 0, 0, 52), Active = true }, sidebar)
	local logo = create("Frame", { BackgroundColor3 = "Inverse", Position = px(16, 14), Size = px(24, 24) }, sideHeader)
	corner(logo, 7)
	if options.Icon then
		icon(logo, options.Icon, 16, "InverseText", { Position = px(4, 4) })
	else
		text(logo, string.upper(string.sub(options.Title or "U", 1, 1)), 14, BOLD, "InverseText", { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER })
	end
	local fading: { TextLabel } = {}
	local fadeAmount = 0
	local function fades(label: TextLabel): TextLabel
		label.TextTransparency = fadeAmount
		table.insert(fading, label)
		return label
	end
	local titleLabel = text(sideHeader, options.Title or "Window", 14, SEMIBOLD, "Text", { Position = px(50, if options.Subtitle then 11 else 0), Size = if options.Subtitle then px(SIDEBAR_WIDE - 62, 14) else px(SIDEBAR_WIDE - 62, 52) })
	fades(titleLabel)
	if options.Subtitle then
		fades(text(sideHeader, options.Subtitle, 11, MEDIUM, "TextFaint", { Position = px(50, 28), Size = px(SIDEBAR_WIDE - 62, 12) }))
	end

	local collapsed = false
	local searchHeight = if options.Search == false then 0 else 40
	local searchBox: TextBox? = nil
	if searchHeight > 0 then
		local holder = create("Frame", { BackgroundColor3 = "SearchField", Position = px(12, 56), Size = UDim2.new(1, -24, 0, 32), Active = true }, sidebar)
		corner(holder, 8)
		icon(holder, "search", 14, "TextFaint", { Position = px(9, 9) })
		searchBox = input(holder, { Position = px(32, 0), Size = UDim2.new(1, -40, 1, 0), PlaceholderText = "Search...", TextSize = 13 })
		holder.InputBegan:Connect(function(event)
			if event.UserInputType == Enum.UserInputType.MouseButton1 or event.UserInputType == Enum.UserInputType.Touch then
				if collapsed then
					self:SetSidebarCollapsed(false)
				end
				task.defer(function()
					(searchBox :: TextBox):CaptureFocus()
				end)
			end
		end)
	end
	local footer = if options.ShowUser then 56 else 0
	local navTop = 56 + searchHeight
	local function sideScroll(name: string): ScrollingFrame
		return create("ScrollingFrame", {
			Name = name,
			Position = px(0, navTop),
			Size = UDim2.new(1, 0, 1, -navTop - footer - 8),
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = AUTO_Y,
			ScrollBarThickness = 0,
			ScrollingDirection = SCROLL_Y,
		}, sidebar)
	end
	local nav = sideScroll("Navigation")
	local navHeight = 0
	local navPill = create("Frame", { BackgroundColor3 = "NavSelected", Position = px(12, 0), Size = UDim2.new(1, -24, 0, 32), Visible = false }, nav)
	corner(navPill, 8)
	local results = sideScroll("Results")
	results.Visible = false
	list(results, 4, { HorizontalAlignment = Enum.HorizontalAlignment.Center })
	if options.ShowUser then
		local player = Players.LocalPlayer
		local holder = create("Frame", { Position = UDim2.new(0, 0, 1, -footer), Size = UDim2.new(1, 0, 0, footer) }, sidebar)
		create("Frame", { BackgroundColor3 = "Divider", Size = UDim2.new(1, 0, 0, 1) }, holder)
		local avatar = create("ImageLabel", { BackgroundColor3 = "Control", Position = px(14, 14), Size = px(28, 28), Image = if player then `rbxthumb://type=AvatarHeadShot&id={math.max(1, player.UserId)}&w=150&h=150` else "" }, holder)
		corner(avatar, 8)
		fades(text(holder, if player then player.DisplayName else "Player", 13, MEDIUM, "Text", { Position = px(52, 14), Size = px(SIDEBAR_WIDE - 64, 13) }))
		fades(text(holder, if player then "@" .. player.Name else "", 11, REGULAR, "TextFaint", { Position = px(52, 31), Size = px(SIDEBAR_WIDE - 64, 11) }))
	end

	local topbar = create("Frame", { Name = "Topbar", Size = UDim2.new(1, 0, 0, 52), Active = true }, main)
	local pageTitle = text(topbar, "", 14, SEMIBOLD, "Text", { Position = px(52, 0), Size = UDim2.new(1, -150, 1, 0) })
	create("Frame", { BackgroundColor3 = "Divider", Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1) }, topbar)
	local function topButton(name: string, position: UDim2, tip: string, action: () -> ())
		local button = create("TextButton", { BackgroundColor3 = "Control", BackgroundTransparency = 1, Position = position, Size = px(28, 28) }, topbar)
		corner(button, 7)
		local glyph = icon(button, name, 16, "TextMuted", { Position = px(6, 6) })
		hoverable(button, function(hovered)
			motion(button, "BackgroundTransparency", if hovered then 0 else 1, 36)
			paint(glyph, "ImageColor3", if hovered then "Text" else "TextMuted")
		end)
		attachTooltip(button, function()
			return tip
		end)
		button.Activated:Connect(action)
	end
	topButton("panel-left", px(14, 12), "Toggle sidebar", function()
		self:SetSidebarCollapsed(not collapsed)
	end)
	local content = create("Frame", { Name = "Content", Position = px(0, 52), Size = UDim2.new(1, 0, 1, -52), ClipsDescendants = true }, main)

	local place = animated(UDim2.new(), function(value: UDim2)
		root.Position = value
	end, 48, 1)
	local extent = animated(size, function(value: Vector2)
		root.Size = px(round(value.X / 2) * 2, round(value.Y / 2) * 2)
	end, 40, 1)
	local origin = Vector2.zero
	local wanted = size
	local moved = false
	local function screen(): Vector2
		return host.AbsoluteSize
	end
	local function clampOrigin(value: Vector2, extentNow: Vector2): Vector2
		local view = screen()
		return Vector2.new(math.clamp(value.X, 80 - extentNow.X, math.max(0, view.X - 80)), math.clamp(value.Y, 0, math.max(0, view.Y - 52)))
	end
	local function fitted(): Vector2
		local view = screen()
		return Vector2.new(math.min(wanted.X, math.max(280, view.X - 24)), math.min(wanted.Y, math.max(220, view.Y - 24)))
	end
	local autoCollapsed = false
	local function setExtent(value: Vector2, instant: boolean)
		if instant then
			extent.Snap(value)
		else
			extent.To(value)
		end
		local narrow = value.X < 600
		if narrow ~= autoCollapsed then
			autoCollapsed = narrow
			self:SetSidebarCollapsed(narrow)
		end
	end
	local function setOrigin(value: Vector2, instant: boolean)
		origin = Vector2.new(round(value.X), round(value.Y))
		if instant then
			place.Snap(px(origin.X, origin.Y))
		else
			place.To(px(origin.X, origin.Y))
		end
	end

	local sideWidth = animated(SIDEBAR_WIDE, function(value: number)
		local width = round(value)
		sidebar.Size = UDim2.new(0, width, 1, 0)
		main.Position = px(width, 0)
		main.Size = UDim2.new(1, -width, 1, 0)
		fadeAmount = math.clamp(1 - ((value - SIDEBAR_SLIM) / (SIDEBAR_WIDE - SIDEBAR_SLIM) - 0.35) / 0.65, 0, 1)
		for _, label in fading do
			label.TextTransparency = fadeAmount
		end
	end, 26, 1)
	function self.SetSidebarCollapsed(_: any, value: boolean)
		if collapsed == value then
			return
		end
		collapsed = value
		sideWidth.To(if value then SIDEBAR_SLIM else SIDEBAR_WIDE)
		if value and searchBox then
			searchBox.Text = ""
			searchBox:ReleaseFocus()
		end
		if searchBox then
			searchBox.Visible = not value
		end
		for _, tab in tabs do
			tab.ShowBadge(not value)
		end
	end

	local function dragWindow(handle: GuiObject)
		local start, from = Vector2.zero, Vector2.zero
		draggable(handle, function(position)
			closePopover()
			moved = true
			start, from = position, origin
			return true
		end, function(position)
			setOrigin(clampOrigin(from + position - start, extent.Goal), false)
		end)
	end
	dragWindow(topbar)
	dragWindow(sideHeader)

	local grip = create("TextButton", { Name = "Resize", AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1), Size = px(20, 20), ZIndex = 40 }, root)
	local gripIcon = icon(grip, "move-diagonal-2", 12, "TextFaint", { Position = px(3, 3), ImageTransparency = 1 })
	hoverable(grip, function(hovered, pressed)
		motion(gripIcon, "ImageTransparency", if hovered or pressed then 0 else 1, 34)
	end)
	do
		local start, from = Vector2.zero, Vector2.zero
		draggable(grip, function(position)
			closePopover()
			moved = true
			start, from = position, extent.Goal
			return true
		end, function(position)
			local view = screen()
			local raw = from + position - start
			local limitX, limitY = math.max(280, view.X - origin.X - 8), math.max(220, view.Y - origin.Y - 8)
			wanted = Vector2.new(math.clamp(raw.X, math.min(minimum.X, limitX), limitX), math.clamp(raw.Y, math.min(minimum.Y, limitY), limitY))
			setExtent(wanted, false)
		end)
	end

	function self.Register(element: any, context: any)
		table.insert(registry, { Element = element, Context = context })
	end
	function self.Unregister(element: any)
		for index = #registry, 1, -1 do
			if registry[index].Element == element then
				table.remove(registry, index)
			end
		end
	end
	local function destroyWhere(test: (any) -> boolean)
		for _, entry in table.clone(registry) do
			if not entry.Element.Destroyed and test(entry.Context) then
				entry.Element:Destroy()
			end
		end
	end
	function self.UnregisterContext(section: any)
		destroyWhere(function(context)
			return context.Section == section
		end)
	end
	function self.UnregisterChildren(parent: any)
		destroyWhere(function(context)
			return context.Parent == parent
		end)
	end

	local function jump(entry: any)
		local page = entry.Context.Page
		page:Select()
		if entry.Context.Section then
			entry.Context.Section:SetOpen(true)
		end
		if entry.Context.Parent then
			entry.Context.Parent.Reveal()
		end
		task.delay(0.3, function()
			if destroyed or entry.Element.Destroyed then
				return
			end
			local scroll: ScrollingFrame = page.Scroll
			local target = entry.Element.Root.AbsolutePosition.Y - scroll.AbsolutePosition.Y + scroll.CanvasPosition.Y - scroll.AbsoluteSize.Y / 3
			local limit = math.max(0, scroll.AbsoluteCanvasSize.Y - scroll.AbsoluteSize.Y)
			motion(scroll, "CanvasPosition", Vector2.new(0, math.clamp(target, 0, limit)), 18)
			entry.Element:Highlight()
		end)
	end
	if searchBox then
		local box = searchBox
		local matches: { any } = {}
		box:GetPropertyChangedSignal("Text"):Connect(function()
			local query = string.lower(box.Text)
			for _, child in results:GetChildren() do
				if child:IsA("GuiObject") then
					child:Destroy()
				end
			end
			table.clear(matches)
			local searching = query ~= ""
			nav.Visible = not searching
			results.Visible = searching
			if not searching then
				return
			end
			for _, entry in registry do
				if #matches < 24 and string.find(string.lower(entry.Element.Title), query, 1, true) then
					table.insert(matches, entry)
					local button = create("TextButton", { BackgroundColor3 = "NavSelected", BackgroundTransparency = 1, Size = UDim2.new(1, -24, 0, 44), LayoutOrder = #matches }, results)
					corner(button, 8)
					text(button, entry.Element.Title, 13, MEDIUM, "Text", { Position = px(10, 8), Size = UDim2.new(1, -20, 0, 13) })
					text(button, entry.Context.Page.Path, 11, MEDIUM, "TextFaint", { Position = px(10, 25), Size = UDim2.new(1, -20, 0, 11) })
					hoverable(button, function(hovered)
						motion(button, "BackgroundTransparency", if hovered then 0 else 1, 40)
					end)
					button.Activated:Connect(function()
						box.Text = ""
						jump(entry)
					end)
				end
			end
			if #matches == 0 then
				text(results, "No results", 13, MEDIUM, "TextFaint", { Size = UDim2.new(1, -24, 0, 36), TextXAlignment = CENTER })
			end
		end)
		box.FocusLost:Connect(function(entered)
			if entered and matches[1] then
				local first = matches[1]
				box.Text = ""
				jump(first)
			end
		end)
	end

	local function makePage(tab: any, name: string): any
		local page: any = { Name = name, Tab = tab }
		page.Path = if name == "" then tab.Title else `{tab.Title} / {name}`
		local scroll = create("ScrollingFrame", {
			Name = "Page",
			Size = UDim2.fromScale(1, 1),
			CanvasSize = UDim2.new(),
			AutomaticCanvasSize = AUTO_Y,
			ScrollBarThickness = 3,
			ScrollBarImageColor3 = "Track",
			ScrollingDirection = SCROLL_Y,
		}, tab.Body)
		page.Scroll = scroll
		page.Show = presence(scroll, tab.Body, 0, 8, 26)
		local inner = create("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y }, scroll)
		padding(inner, 20, 20, 20, 8)
		list(inner, 0)
		local blocks = 0
		local columns: any = nil
		local function newColumns(): any
			blocks += 1
			local frame = create("Frame", { Name = "Columns", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = blocks }, inner)
			local layout = list(frame, 12, { FillDirection = HORIZONTAL })
			local block: any = { Frame = frame, Count = { Left = 0, Right = 0 } }
			for order, side in { "Left", "Right" } do
				local column = create("Frame", { Name = side, Size = UDim2.new(0.5, -6, 0, 0), AutomaticSize = AUTO_Y, LayoutOrder = order }, frame)
				list(column, 0)
				block[side] = column
			end
			local function arrange()
				local width = frame.AbsoluteSize.X
				if width <= 0 then
					return
				end
				if width < 500 then
					layout.FillDirection = Enum.FillDirection.Vertical
					layout.Padding = UDim.new(0, 0)
					block.Left.Size = UDim2.new(1, 0, 0, 0)
					block.Right.Size = UDim2.new(1, 0, 0, 0)
				else
					local left = math.floor((width - 12) / 2)
					layout.FillDirection = HORIZONTAL
					layout.Padding = UDim.new(0, 12)
					block.Left.Size = px(left, 0)
					block.Right.Size = px(width - 12 - left, 0)
				end
			end
			frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(arrange)
			arrange()
			return block
		end
		function page.AddSection(_: any, value: any): any
			local sectionOptions = if type(value) == "string" then { Title = value } else value or {} :: any
			if sectionOptions.Side == "Full" then
				columns = nil
				blocks += 1
				return makeSection(self, page, sectionOptions, inner, blocks)
			end
			columns = columns or newColumns()
			local side = sectionOptions.Side or (if columns.Count.Left <= columns.Count.Right then "Left" else "Right")
			columns.Count[side] += 1
			return makeSection(self, page, sectionOptions, columns[side], columns.Count[side])
		end
		function page.AddStats(_: any, stats: { any }): { any }
			columns = nil
			blocks += 1
			return makeStats(page, stats, inner, blocks)
		end
		function page.AddWelcome(_: any, value: any): any
			local welcomeOptions: any = value or (if type(options.Welcome) == "table" then options.Welcome else {})
			columns = nil
			blocks += 1
			local wrap = create("Frame", { Name = "WelcomeBanner", LayoutOrder = blocks, Size = UDim2.new(1, 0, 0, 92) }, inner)
			local card = create("Frame", { BackgroundColor3 = "Card", Size = UDim2.new(1, 0, 0, 80) }, wrap)
			corner(card, 10)
			stroke(card, "CardBorder")
			local holder, _, title, description = welcomeContent(card, welcomeOptions)
			if self.WelcomePending then
				holder.Visible = false
				self.WelcomeBanner = holder
			end
			local handle = {}
			function handle.SetTitle(_: any, message: string)
				title.Text = message
			end
			function handle.SetDescription(_: any, message: string)
				description.Text = message
			end
			return handle
		end
		function page.AddConfigSection(_: any, value: any): any
			return self.BuildConfigSection(page, value)
		end
		function page.Select(_: any)
			tab.Open(page)
		end
		table.insert(tab.Pages, page)
		return page
	end

	local function selectTab(tab: any, instant: boolean?)
		if current == tab then
			return
		end
		closePopover()
		hideTooltip()
		if current then
			current.Paint(false)
			current.Body.Visible = false
			if current.Page then
				current.Page.Show.Snap(false)
			end
		end
		local first = current == nil
		current = tab
		tab.Paint(true)
		tab.Body.Visible = true
		pageTitle.Text = tab.Title
		navPill.Visible = true
		local target = px(12, tab.Y)
		if first or instant then
			navPill.Position = target
		else
			motion(navPill, "Position", target, 30, 0.92)
		end
		if tab.Page then
			if first then
				tab.Page.Show.Snap(true)
			else
				tab.Page.Show.Show()
			end
		end
	end

	function self.AddGroup(_: any, title: string)
		if navHeight > 0 then
			navHeight += 10
		end
		fades(text(nav, title, 11, MEDIUM, "TextFaint", { Position = px(20, navHeight + 4), Size = px(SIDEBAR_WIDE - 40, 12) }))
		navHeight += 24
	end

	function self.AddTab(_: any, value: any): any
		local tabOptions = if type(value) == "string" then { Title = value } else value
		if type(tabOptions) ~= "table" or not tabOptions.Title then
			error("AddTab needs a Title", 2)
		end
		local tab: any = { Title = tabOptions.Title, Pages = {}, Y = navHeight }
		local button = create("TextButton", { BackgroundColor3 = "NavHover", BackgroundTransparency = 1, Position = px(12, navHeight), Size = UDim2.new(1, -24, 0, 32), ZIndex = 2 }, nav)
		corner(button, 8)
		navHeight += 36
		local glyph = icon(button, tabOptions.Icon or "square", 16, "TextMuted", { Position = px(8, 8) })
		local label = fades(text(button, tab.Title, 14, MEDIUM, "TextSoft", { Position = px(34, 0), Size = px(SIDEBAR_WIDE - 24 - 44, 32) }))
		local chip: Frame? = nil
		tab.Body = create("Frame", { Name = tab.Title, Size = UDim2.fromScale(1, 1), Visible = false }, content)
		local bar: Frame? = nil
		local underline: Frame? = nil
		local barButtons: { [any]: { Label: TextLabel, X: number, Width: number } } = {}
		local barX = 20
		tab.Paint = function(selected: boolean)
			paint(glyph, "ImageColor3", if selected then "Text" else "TextMuted")
			paint(label, "TextColor3", if selected then "Text" else "TextSoft")
			if selected then
				motion(button, "BackgroundTransparency", 1, 36)
			end
		end
		hoverable(button, function(hovered)
			motion(button, "BackgroundTransparency", if hovered and current ~= tab then 0 else 1, 36)
		end)
		attachTooltip(button, function()
			return if collapsed then tab.Title else nil
		end)
		button.Activated:Connect(function()
			selectTab(tab)
		end)

		tab.Open = function(page: any)
			if tab.Page ~= page then
				closePopover()
				local previous = tab.Page
				tab.Page = page
				if previous then
					previous.Show.Snap(false)
				end
				if current == tab then
					page.Show.Show()
				end
				for other, entry in barButtons do
					paint(entry.Label, "TextColor3", if other == page then "Text" else "TextMuted")
				end
				local entry = barButtons[page]
				if entry and underline then
					motion(underline, "Position", UDim2.new(0, entry.X, 1, -2), 30, 0.95)
					motion(underline, "Size", px(entry.Width, 2), 30)
				end
			end
			selectTab(tab)
		end
		local function addPage(name: string): any
			local holder: Frame
			if not bar then
				local created = create("Frame", { Name = "Pages", Size = UDim2.new(1, 0, 0, 40) }, tab.Body)
				bar = created
				create("Frame", { BackgroundColor3 = "Divider", Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1) }, created)
				underline = create("Frame", { BackgroundColor3 = "Inverse", Position = UDim2.new(0, 20, 1, -2), Size = px(0, 2), ZIndex = 3 }, created)
				local below = create("Frame", { Name = "Body", Position = px(0, 40), Size = UDim2.new(1, 0, 1, -40), ClipsDescendants = true }, tab.Body)
				tab.PageHost = below
			end
			holder = bar :: Frame
			local width = measure(name, 14, MEDIUM) + 4
			local pageButton = create("TextButton", { Position = px(barX, 0), Size = px(width, 40) }, holder)
			local pageLabel = text(pageButton, name, 14, MEDIUM, "TextMuted", { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER, TextTruncate = NO_TRUNCATE })
			local realBody = tab.Body
			tab.Body = tab.PageHost
			local page = makePage(tab, name)
			tab.Body = realBody
			barButtons[page] = { Label = pageLabel, X = barX, Width = width }
			barX += width + 20
			hoverable(pageButton, function(hovered)
				if tab.Page ~= page then
					paint(pageLabel, "TextColor3", if hovered then "TextSoft" else "TextMuted")
				end
			end)
			pageButton.Activated:Connect(function()
				tab.Open(page)
			end)
			if not tab.Page then
				tab.Page = page
				paint(pageLabel, "TextColor3", "Text", true)
				local line = underline :: Frame
				line.Position = UDim2.new(0, 20, 1, -2)
				line.Size = px(width, 2)
				if current == tab then
					page.Show.Snap(true)
				end
			end
			return page
		end
		local function default(): any
			if not tab.Default then
				if bar then
					tab.Default = tab.Pages[1]
				else
					tab.Default = makePage(tab, "")
					tab.Page = tab.Default
					if current == tab then
						tab.Default.Show.Snap(true)
					end
				end
			end
			return tab.Default
		end
		function tab.AddPage(_: any, name: string): any
			if tab.Default and not bar then
				error("Use either tab:AddSection directly or tab:AddPage, not both on the same tab", 2)
			end
			return addPage(name)
		end
		function tab.AddSection(_: any, sectionOptions: any): any
			return default():AddSection(sectionOptions)
		end
		function tab.AddStats(_: any, stats: { any }): { any }
			return default():AddStats(stats)
		end
		function tab.AddWelcome(_: any, value: any): any
			return default():AddWelcome(value)
		end
		function tab.AddConfigSection(_: any, value: any): any
			return default():AddConfigSection(value)
		end
		function tab.Select(_: any)
			selectTab(tab)
		end
		function tab.ShowBadge(value: boolean)
			if chip then
				chip.Visible = value
			end
		end
		function tab.SetBadge(_: any, message: string?)
			if chip then
				chip:Destroy()
				chip = nil
			end
			if message then
				chip = badge(button, message, "Gray", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 6), Visible = not collapsed })
			end
		end
		nav.AutomaticCanvasSize = Enum.AutomaticSize.None
		nav.CanvasSize = px(0, navHeight)
		table.insert(tabs, tab)
		if not current then
			selectTab(tab)
		end
		return tab
	end

	local dialogOpen: any = nil
	function self.Dialog(_: any, dialogOptions: any): any
		if dialogOpen then
			dialogOpen:Close()
		end
		closePopover()
		local scrim = create("TextButton", { Name = "Dialog", BackgroundColor3 = Color3.new(), BackgroundTransparency = 0.45, Size = UDim2.fromScale(1, 1), ZIndex = 60 }, root)
		corner(scrim, 12)
		local card = create("Frame", { BackgroundColor3 = "Popup", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = px(math.min(360, extent.Goal.X - 40), 0), AutomaticSize = AUTO_Y, Active = true }, scrim)
		corner(card, 12)
		stroke(card, "PopupBorder")
		padding(card, 20, 20, 20, 20)
		list(card, 10)
		if dialogOptions.Icon then
			icon(card, dialogOptions.Icon, 20, "TextSoft", { LayoutOrder = 0 })
		end
		text(card, dialogOptions.Title or "", 16, SEMIBOLD, "Text", { Size = UDim2.new(1, 0, 0, 16), AutomaticSize = AUTO_Y, TextWrapped = true, TextTruncate = NO_TRUNCATE, LayoutOrder = 1 })
		if dialogOptions.Description then
			text(card, dialogOptions.Description, 14, REGULAR, "TextMuted", { Size = UDim2.new(1, 0, 0, 14), AutomaticSize = AUTO_Y, TextWrapped = true, TextTruncate = NO_TRUNCATE, LineHeight = 17 / 14, LayoutOrder = 2 })
		end
		local show2 = presence(scrim, root, 0, 0, 28)
		local handle: any = {}
		function handle.Close(_: any)
			if dialogOpen ~= handle then
				return
			end
			dialogOpen = nil
			show2.Hide(function()
				scrim:Destroy()
			end)
		end
		local entries = dialogOptions.Buttons or { { Title = "OK", Variant = "Primary" } }
		local holder = create("Frame", { Size = UDim2.new(1, 0, 0, 40), LayoutOrder = 3 }, card)
		local rowFrame = create("Frame", { Position = px(0, 8), Size = UDim2.new(1, 0, 0, 32) }, holder)
		local buttons = {}
		for _, entry in entries do
			table.insert(buttons, makeButton(rowFrame, {
				Title = entry.Title,
				Variant = entry.Variant,
				Callback = function()
					handle:Close()
					run(entry.Callback)
				end,
			}).Button)
		end
		distribute(rowFrame, buttons, 8, function()
			return #buttons
		end, 32)
		dialogOpen = handle
		show2.Show()
		return handle
	end

	local pill = create("TextButton", { Name = "Restore", BackgroundColor3 = "Rail", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 12), Size = px(120, 36) }, host)
	corner(pill, 10)
	stroke(pill, "Divider")
	icon(pill, options.Icon or "layout-grid", 14, "Text", { Position = px(13, 11) })
	local pillLabel = text(pill, options.Title or "Open", 13, MEDIUM, "Text", { Position = px(36, 0), Size = UDim2.new(1, -46, 1, 0) })
	task.spawn(function()
		pill.Size = px(math.ceil((measure(pillLabel.Text, 13, MEDIUM) + 52) / 2) * 2, 36)
	end)
	local pillShow = presence(pill, host, 0, -10, 26)
	pill.Activated:Connect(function()
		self:SetVisible(true)
	end)

	local introSkip: (() -> ())? = nil
	local introStop: (() -> ())? = nil
	local visibleAfterIntro = true
	local launched = false
	local keyOptions: any = options.Key
	local unlocked = keyOptions == nil
	local keyWaiters: { thread } = {}
	local welcomeOptions: any = if type(options.Welcome) == "table" then options.Welcome else {}
	self.WelcomePending = (keyOptions ~= nil and options.Welcome ~= false) or (options.Welcome and options.Intro ~= false)

	local function releaseKey()
		local waiting = keyWaiters
		keyWaiters = {}
		for _, thread in waiting do
			task.spawn(thread, unlocked)
		end
	end
	function self.WaitForKey(_: any): boolean
		if unlocked or destroyed then
			return unlocked
		end
		table.insert(keyWaiters, coroutine.running())
		return coroutine.yield()
	end

	function self.PlayIntro(_: any, custom: any)
		if destroyed or introStop then
			return
		end
		local intro: any = custom or (if type(options.Intro) == "table" then options.Intro else {})
		visibleAfterIntro = true
		closePopover()
		hideTooltip()
		pillShow.Snap(false)
		show.Snap(false)
		if GuiService.ReducedMotionEnabled and unlocked then
			if self.WelcomeBanner then
				self.WelcomeBanner.Visible = true
			end
			self.WelcomePending = false
			show.Show()
			run(intro.OnFinished)
			return
		end

		local duration = math.clamp(tonumber(intro.Duration) or 2.6, 1.2, 15)
		local expands = intro.Style ~= "Fade"
		local hasProgress = intro.Progress ~= false
		local title: string = intro.Title or options.Title or ""
		local messages: { string } = intro.Messages or {}
		local subtitle: string = messages[1] or intro.Subtitle or options.Subtitle or ""
		local logoIcon: string? = intro.Icon or options.Icon

		local layer = create("Frame", { Name = "Intro", Size = UDim2.fromScale(1, 1), ZIndex = 0 }, host)
		local dim = create("Frame", { BackgroundColor3 = Color3.new(), BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, layer)
		local panel = create("TextButton", { Name = "Panel", BackgroundColor3 = intro.Background or "Background", ZIndex = 2, ClipsDescendants = true }, layer)
		local panelCorner = corner(panel, 18)
		stroke(panel, "Divider")

		local mark = create("Frame", { BackgroundColor3 = intro.LogoColor or "Inverse", Position = px(20, 20), Size = px(36, 36), ZIndex = 3 }, panel)
		local markCorner = corner(mark, 10)
		if logoIcon then
			icon(mark, logoIcon, 20, "InverseText", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.58, 0.58) })
		else
			text(mark, string.upper(string.sub(title, 1, 1)), 20, BOLD, "InverseText", { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER })
		end
		local glyph: any = mark:FindFirstChildWhichIsA("GuiObject")
		if intro.LogoIconColor then
			bindings[glyph] = nil
			glyph[if logoIcon then "ImageColor3" else "TextColor3"] = intro.LogoIconColor
		end

		local titleText = text(panel, title, 18, SEMIBOLD, "Text", { Position = px(62, if subtitle ~= "" then 20 else 29), Size = px(600, 18), TextTransparency = 1, TextTruncate = NO_TRUNCATE })
		local subText = text(panel, subtitle, 13, MEDIUM, "TextMuted", { Position = px(62, 43), Size = px(600, 13), TextTransparency = 1, TextTruncate = NO_TRUNCATE })
		local rail = create("Frame", { BackgroundColor3 = "Track", BackgroundTransparency = 1, Position = px(20, 74), Size = UDim2.new(1, -40, 0, 2), Visible = hasProgress }, panel)
		corner(rail, 1)
		local fill = create("Frame", { BackgroundColor3 = intro.Accent or "Accent", BackgroundTransparency = 1, Size = UDim2.fromScale(0, 1) }, rail)
		corner(fill, 1)

		local middle = screen() / 2
		local extentNow, middleNow = Vector2.new(76, 76), middle
		local shake = 0
		local flyer: any = nil
		local flyerMove: any = nil
		local function placePanel()
			local width, height = round(extentNow.X / 2) * 2, round(extentNow.Y / 2) * 2
			panel.Size = px(width, height)
			local offset = if shake > 0.02 then round(math.sin(shake * 34) * shake * 14) else 0
			panel.Position = px(round(middleNow.X) - width / 2 + offset, round(middleNow.Y) - height / 2)
			if flyer and not flyerMove then
				flyer.Position = panel.Position
				flyer.Size = px(width, 80)
			end
		end
		local panelExtent = animated(extentNow, function(value: Vector2)
			extentNow = value
			placePanel()
		end, 15, 1)
		local panelMiddle = animated(middle, function(value: Vector2)
			middleNow = value
			placePanel()
		end, 15, 1)
		local rounding = animated(18, function(value: number)
			panelCorner.CornerRadius = UDim.new(0, round(value))
		end, 15, 1)
		placePanel()

		local panelShow = presence(panel, layer, 0, 10, if expands then 14 else 18)
		local filled = animated(0, function(value: number)
			fill.Size = UDim2.fromScale(math.clamp(value, 0, 1), 1)
		end, 24, 1)
		local ended = false
		local clock = 0
		local step = 0
		local messageIndex = 1
		local wideWidth = 240
		local endAt = duration - (if expands then 0.8 else 0.85)
		local expandAt = math.min(0.42, duration * 0.17)
		local progressAt = expandAt + 0.12
		local timeline: RBXScriptConnection? = nil
		local sound: any = nil
		local readyToMeasure = false

		local span = math.max(0.1, endAt - progressAt)
		local loadTime = span - math.min(0.5, span * 0.2)
		local chunks = math.clamp(math.floor(loadTime * 2.6 + 0.5), math.max(4, #messages - 1), math.max(16, #messages))
		local chunkEnds: { number }, chunkGoals: { number } = {}, {}
		do
			local random = Random.new()
			local stall = math.floor(chunks * random:NextNumber(0.65, 0.85)) + 1
			local totalTime, totalAmount = 0, 0
			for index = 1, chunks do
				local time = random:NextNumber(0.45, 1.35)
				local amount = random:NextNumber(0.35, 1.7)
				if index == stall then
					time, amount = 2.1, 0.25
				elseif index == chunks then
					time, amount = 0.6, 1.3
				end
				totalTime += time
				totalAmount += amount
				chunkEnds[index] = totalTime
				chunkGoals[index] = totalAmount
			end
			for index = 1, chunks do
				chunkEnds[index] *= loadTime / totalTime
				chunkGoals[index] /= totalAmount
			end
		end
		local function loadingAt(time: number): (number, number)
			if time <= 0 then
				return 0, 1
			end
			if intro.Loading == "Smooth" then
				local alpha = math.min(time / loadTime, 1)
				return alpha * alpha * (3 - 2 * alpha), math.min(#messages, math.floor(alpha * #messages) + 1)
			end
			for index = 1, chunks do
				if time < chunkEnds[index] then
					local startTime = if index > 1 then chunkEnds[index - 1] else 0
					local startGoal = if index > 1 then chunkGoals[index - 1] else 0
					local within = (time - startTime) / (chunkEnds[index] - startTime)
					local message = math.floor((index - 1) * math.max(1, #messages - 1) / chunks) + 1
					return startGoal + (chunkGoals[index] - startGoal) * (0.8 + 0.2 * within), message
				end
			end
			return 1, #messages
		end

		local function finish()
			if ended then
				return
			end
			ended = true
			if timeline then
				timeline:Disconnect()
				timeline = nil
			end
			introSkip = nil
			introStop = nil
			show.Slide = 1
			layer:Destroy()
			if flyer then
				flyer:Destroy()
				flyer = nil
			end
			self.WelcomePending = false
			if self.WelcomeBanner then
				self.WelcomeBanner.Visible = true
				self.WelcomeBanner = nil
			end
			if sound then
				local playing = sound
				task.delay(4, function()
					playing:Destroy()
				end)
			end
			if not destroyed then
				run(intro.OnFinished)
			end
		end
		introStop = finish

		local function reveal()
			step = 4
			if not visibleAfterIntro then
				panelShow.Hide(finish)
				return
			end
			modal.Visible = true
			if expands then
				show.Slide = 0
				show.Show()
				task.delay(0.36, function()
					finish()
				end)
			else
				panelShow.Hide(function()
					if visibleAfterIntro and not destroyed then
						show.Show()
					end
					finish()
				end)
			end
		end
		local enterKey: () -> () = function() end
		local welcome: () -> () = function() end
		local welcomed = not self.WelcomePending
		local leave: () -> ()
		leave = function()
			if step >= 3 then
				return
			end
			if not unlocked then
				if step == 2 then
					enterKey()
				end
				return
			end
			if not welcomed then
				if step == 2 then
					welcome()
				end
				return
			end
			step = 3
			clock = math.max(clock, endAt)
			endAt = clock
			motion(dim, "BackgroundTransparency", 1, 12)
			if not expands or not visibleAfterIntro then
				return
			end
			if flyer then
				local from = Vector2.new(panel.Position.X.Offset, panel.Position.Y.Offset)
				local banner = self.WelcomeBanner
				if banner then
					flyerMove = animated(from, function(value: Vector2)
						if flyer then
							flyer.Position = px(round(value.X), round(value.Y))
						end
					end, 15, 1)
					flyer.Size = px(math.max(flyer.Size.X.Offset, 320), 80)
					;(flyerMove :: any).To(banner.AbsolutePosition - host.AbsolutePosition)
				else
					flyerMove = animated(from, function() end, 15, 1)
					for _, item in flyer:GetDescendants() do
						if item:IsA("TextLabel") then
							motion(item, "TextTransparency", 1, 34)
						elseif item:IsA("ImageLabel") then
							motion(item, "ImageTransparency", 1, 34)
							motion(item, "BackgroundTransparency", 1, 34)
						end
					end
				end
			end
			for _, label in { titleText, subText } do
				motion(label, "TextTransparency", 1, 34)
			end
			motion(rail, "BackgroundTransparency", 1, 34)
			motion(fill, "BackgroundTransparency", 1, 34)
			paint(panel, "BackgroundColor3", "Background")
			local target = extent.Goal
			target = Vector2.new(round(target.X / 2) * 2, round(target.Y / 2) * 2)
			panelExtent.To(target)
			panelMiddle.To(origin + target / 2)
			rounding.To(12)
			motion(panelExtent, "Value", target, 19)
			motion(panelMiddle, "Value", origin + target / 2, 19)
			motion(mark, "Position", px(16, 14), 19)
			motion(mark, "Size", px(24, 24), 19)
			markCorner.CornerRadius = UDim.new(0, 7)
			if glyph:IsA("TextLabel") then
				motion(glyph, "TextSize", 14, 19)
			end
		end

		local formShow: any = nil
		local cross: any = nil
		local orb: any = nil
		local orbCheck: any = nil
		local orbRadius: any = nil
		local function setCaption(value: string)
			motion(subText, "TextTransparency", 1, 55)
			task.delay(0.08, function()
				if ended or step >= 6 or step == 3 then
					return
				end
				subText.Text = value
				subText.Position = px(72, 47)
				motion(subText, "Position", px(72, 43), 24)
				motion(subText, "TextTransparency", 0, 24)
			end)
		end

		welcome = function()
			step = 6
			welcomed = true
			if formShow then
				formShow.Hide()
			end
			if cross then
				motion(cross, "ImageTransparency", 1, 34)
			end
			for _, label in { titleText, subText } do
				motion(label, "TextTransparency", 1, 34)
			end
			motion(rail, "BackgroundTransparency", 1, 34)
			motion(fill, "BackgroundTransparency", 1, 34)
			motion(mark, "BackgroundTransparency", 1, 30)
			motion(glyph, if glyph:IsA("TextLabel") then "TextTransparency" else "ImageTransparency", 1, 30)

			flyer = create("Frame", { Name = "WelcomeFlyer", ZIndex = 10, Position = panel.Position, Size = px(panel.AbsoluteSize.X, 80) }, host)
			local _, avatar, name, detail = welcomeContent(flyer, welcomeOptions)
			for _, label in { name, detail } do
				label.TextTruncate = NO_TRUNCATE
				label.TextTransparency = 1
				label.Position += px(0, 8)
			end
			avatar.ImageTransparency = 1
			avatar.BackgroundTransparency = 1
			if orb then
				local avatarCorner = avatar:FindFirstChildOfClass("UICorner") :: UICorner
				avatar.Position = orb.Position
				avatar.Size = orb.Size
				avatarCorner.CornerRadius = UDim.new(0, 17)
				local avatarRadius = animated(17, function(value: number)
					avatarCorner.CornerRadius = UDim.new(0, round(value))
				end, 13, 1)
				for _, item in { orb, avatar } do
					motion(item, "Position", px(20, 20), 13)
					motion(item, "Size", px(40, 40), 13)
				end
				orbRadius.To(12)
				avatarRadius.To(12)
				motion(orbCheck, "ImageTransparency", 1, 20)
				task.delay(0.5, function()
					motion(orb, "BackgroundTransparency", 1, 20)
				end)
			else
				avatar.Position = px(20, 28)
			end
			task.spawn(function()
				local width = math.max(measure(name.Text, 16, SEMIBOLD), measure(detail.Text, 13, MEDIUM))
				if ended or step ~= 6 then
					return
				end
				panelExtent.To(Vector2.new(math.clamp(width + 98, 220, math.max(220, screen().X - 40)), 80))
			end)
			task.delay(if orb then 0.1 else 0.16, function()
				motion(avatar, "ImageTransparency", 0, 11)
				motion(avatar, "BackgroundTransparency", 0, 11)
				if not orb then
					motion(avatar, "Position", px(20, 20), 14)
				end
			end)
			task.delay(0.26, function()
				motion(name, "TextTransparency", 0, 14)
				motion(name, "Position", px(74, 22), 14)
			end)
			task.delay(0.36, function()
				motion(detail, "TextTransparency", 0, 14)
				motion(detail, "Position", px(74, 44), 14)
			end)
			task.delay(math.clamp(tonumber(welcomeOptions.Duration) or 1.9, 0.8, 10), function()
				if not ended and step == 6 then
					step = 2
					leave()
				end
			end)
		end

		enterKey = function()
			step = 5
			motion(rail, "BackgroundTransparency", 1, 30)
			motion(fill, "BackgroundTransparency", 1, 30)
			setCaption(keyOptions.Subtitle or "Enter your key to continue")
			panelExtent.To(Vector2.new(380, 178))

			-- Practically invisible: keeps both pictures loaded, so neither pops in later
			icon(panel, "check", 18, "AccentText", { ImageTransparency = 0.99 })
			local player = Players.LocalPlayer
			if player then
				create("ImageLabel", { BackgroundTransparency = 1, ImageTransparency = 0.99, Size = px(40, 40), Image = `rbxthumb://type=AvatarHeadShot&id={math.max(1, player.UserId)}&w=150&h=150` }, panel)
			end
			local form = create("Frame", { Name = "KeyForm", Position = px(0, 76), Size = UDim2.new(1, 0, 0, 130) }, panel)
			local fieldFrame, outline = field(form, { Position = px(20, 0), Size = UDim2.new(1, -40, 0, 36) })
			icon(fieldFrame, "lock", 14, "TextFaint", { Position = px(12, 11) })
			local box = input(fieldFrame, { Position = px(36, 0), Size = UDim2.new(1, -48, 1, 0), PlaceholderText = keyOptions.Placeholder or "Your key" })
			local status = input(form, { Position = px(20, 92), Size = UDim2.new(1, -40, 0, 22), TextSize = 13, TextEditable = false, TextTransparency = 1, ClipsDescendants = false })
			local hasLink = type(keyOptions.Link) == "string" and keyOptions.Link ~= ""
			local busy = false
			local nextTry = 0

			local function say(message: string?, token: string)
				if message then
					status.Text = message
					paint(status, "TextColor3", token, true)
					status.TextTransparency = 1
					motion(status, "TextTransparency", 0, 18)
					panelExtent.To(Vector2.new(380, 204))
				else
					motion(status, "TextTransparency", 1, 34)
					panelExtent.To(Vector2.new(380, 178))
				end
			end
			local send: () -> () = function() end
			local full = if hasLink then UDim2.new(0.5, -24, 0, 34) else UDim2.new(1, -40, 0, 34)
			local submit = create("TextButton", {
				BackgroundColor3 = "Accent",
				AnchorPoint = Vector2.new(0.5, 0.5),
				Position = if hasLink then UDim2.new(0.75, -8, 0, 65) else UDim2.new(0.5, 0, 0, 65),
				Size = full,
			}, form)
			local submitCorner = corner(submit, 8)
			local submitRadius = animated(8, function(value: number)
				submitCorner.CornerRadius = UDim.new(0, round(value))
			end, 20, 1)
			local submitLabel = text(submit, keyOptions.ButtonText or "Continue", 14, MEDIUM, "AccentText", { Size = UDim2.fromScale(1, 1), TextXAlignment = CENTER, TextTruncate = NO_TRUNCATE })
			local spinner = icon(submit, "loader-circle", 16, "AccentText", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), ImageTransparency = 1 })
			hoverable(submit, function(hovered, pressed)
				motion(submit, "BackgroundTransparency", if busy then 0 elseif pressed then 0.3 elseif hovered then 0.14 else 0, 40)
			end)
			submit.Activated:Connect(function()
				send()
			end)
			local function setChecking(checking: boolean)
				motion(submit, "BackgroundTransparency", 0, 40)
				motion(submit, "Size", if checking then px(34, 34) else full, 20)
				submitRadius.To(if checking then 17 else 8)
				motion(submitLabel, "TextTransparency", if checking then 1 else 0, if checking then 50 else 18)
				motion(spinner, "ImageTransparency", if checking then 0 else 1, if checking then 16 else 50)
			end
			local spinning = RunService.RenderStepped:Connect(function(delta)
				if spinner.ImageTransparency < 1 then
					spinner.Rotation = (spinner.Rotation + delta * 400) % 360
				end
			end)
			form.Destroying:Once(function()
				spinning:Disconnect()
			end)
			local function accept()
				orb = create("Frame", { Name = "Orb", BackgroundColor3 = "Accent", Position = UDim2.new(submit.Position.X.Scale, submit.Position.X.Offset - 17, 0, 124), Size = px(34, 34), ZIndex = 5 }, panel)
				local orbCorner = corner(orb, 17)
				orbRadius = animated(17, function(value: number)
					orbCorner.CornerRadius = UDim.new(0, round(value))
				end, 13, 1)
				orbCheck = icon(orb, "check", 18, "AccentText", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5) })
				local sweep = create("UIGradient", {
					Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0),
						NumberSequenceKeypoint.new(0.47, 0),
						NumberSequenceKeypoint.new(0.53, 1),
						NumberSequenceKeypoint.new(1, 1),
					}),
					Offset = Vector2.new(-0.55, 0),
				}, orbCheck)
				spinner.Parent = orb
				motion(spinner, "ImageTransparency", 1, 40)
				submit.Visible = false
				task.delay(0.1, function()
					TweenService:Create(sweep, TweenInfo.new(0.42, Enum.EasingStyle.Cubic, Enum.EasingDirection.Out), { Offset = Vector2.new(0.55, 0) }):Play()
				end)
				local ring = create("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = px(34, 34), ZIndex = 0 }, orb)
				create("UICorner", { CornerRadius = UDim.new(0.5, 0) }, ring)
				local ringStroke = create("UIStroke", { Color = "Accent", Thickness = 2, Transparency = 1 }, ring)
				task.delay(0.16, function()
					ringStroke.Transparency = 0.35
					TweenService:Create(ring, TweenInfo.new(0.75, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = px(72, 72) }):Play()
					TweenService:Create(ringStroke, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Transparency = 1, Thickness = 1 }):Play()
				end)
				if formShow then
					formShow.Hide()
				end
				if cross then
					motion(cross, "ImageTransparency", 1, 34)
				end
				setCaption("Key accepted")
				motion(orb, "Position", UDim2.new(0.5, -17, 0, 80), 13)
				panelExtent.To(Vector2.new(300, 138))
			end
			if hasLink then
				makeButton(form, {
					Title = "Get a key",
					Callback = function()
						setclipboard("https://argon.ggrime.xyz/key/argonhub")
						say("Copied the link!", "TextMuted")
					end,
				}, { Position = px(20, 48), Size = UDim2.new(0.5, -24, 0, 34) })
			end

			local function reject(message: string)
				shake = 0.55
				paint(outline, "Color", "Danger")
				say(message, "Danger")
			end
			send = function()
				if busy or ended or step ~= 5 then
					return
				end
				local key = string.match(box.Text, "^%s*(.-)%s*$") or ""
				if key == "" then
					reject("Enter your key first")
					return
				end
				if os.clock() < nextTry then
					return
				end
				busy = true
				box.TextEditable = false
				box:ReleaseFocus()
				setChecking(true)
				motion(status, "TextTransparency", 1, 34)
				paint(outline, "Color", "ControlBorder")
				local began = os.clock()
				local ok, valid, message = pcall(keyOptions.Check, key)
				task.wait(math.max(0, 0.7 - (os.clock() - began)))
				if ended or destroyed then
					return
				end
				if not ok then
					warn("[Argon] Key check failed: " .. tostring(valid))
				end
				if ok and valid == true then
					accept()
					unlocked = true
					run(keyOptions.OnSuccess, key)
					releaseKey()
					task.wait(0.95)
					if ended or step ~= 5 then
						return
					end
					step = 2
					leave()
					return
				end
				setChecking(false)
				busy = false
				box.TextEditable = true
				nextTry = os.clock() + 1
				reject(if ok and type(message) == "string" then message elseif ok then "This key isn't valid" else "Something went wrong. Try again in a moment")
			end
			box.Focused:Connect(function()
				paint(outline, "Color", "Accent")
			end)
			box.FocusLost:Connect(function(entered)
				if entered then
					send()
				elseif not busy then
					paint(outline, "Color", "ControlBorder")
				end
			end)

			local close = create("TextButton", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = px(28, 28), ZIndex = 4 }, panel)
			cross = icon(close, "x", 14, "TextFaint", { Position = px(7, 7), ImageTransparency = 1 })
			motion(cross, "ImageTransparency", 0, 14)
			hoverable(close, function(hovered)
				paint(cross, "ImageColor3", if hovered then "Text" else "TextFaint")
			end)
			close.Activated:Connect(function()
				if step == 5 and not busy then
					step = 7
					panelShow.Hide(function()
						self:Destroy()
					end)
					motion(dim, "BackgroundTransparency", 1, 16)
				end
			end)
			formShow = presence(form, panel, 0, 10, 16)
			task.delay(0.12, function()
				if not ended and formShow then
					formShow.Show()
				end
			end)
		end

		if intro.Skippable ~= false then
			introSkip = leave
			panel.Activated:Connect(leave)
		end

		task.spawn(function()
			local longest = measure(title, 18, SEMIBOLD)
			longest = math.max(longest, measure(subtitle, 13, MEDIUM))
			for _, message in messages do
				longest = math.max(longest, measure(message, 13, MEDIUM))
			end
			wideWidth = math.clamp(longest + 96, 200, math.max(200, screen().X - 40))
			readyToMeasure = true
		end)
		if intro.Sound then
			sound = create("Sound", { SoundId = if tonumber(intro.Sound) then "rbxassetid://" .. intro.Sound else intro.Sound, Volume = intro.Volume or 0.4 }, getLayers().Gui)
		end

		local warmup = 0
		timeline = RunService.RenderStepped:Connect(function(delta)
			if destroyed then
				finish()
				return
			end
			local center = screen() / 2
			if center ~= middle then
				middle = center
				if step < 3 or step >= 5 then
					panelMiddle.Snap(center)
				elseif expands and visibleAfterIntro then
					local target = Vector2.new(round(extent.Goal.X / 2) * 2, round(extent.Goal.Y / 2) * 2)
					panelExtent.Snap(target)
					panelMiddle.Snap(origin + target / 2)
				else
					panelMiddle.Snap(center)
				end
			end
			if step == 0 then
				warmup += 1
				if (warmup < 3 or delta > 0.05 or not readyToMeasure) and warmup < 45 then
					return
				end
				step = 1
				panelShow.Show()
				if intro.Dim then
					motion(dim, "BackgroundTransparency", 1 - math.clamp(intro.Dim, 0, 1), 8)
				end
				if sound then
					sound:Play()
				end
				return
			end
			clock += math.min(delta, 0.05)
			if shake > 0 then
				shake = math.max(0, shake - delta * 2.2)
				placePanel()
			end
			if flyerMove and self.WelcomeBanner then
				local goal = self.WelcomeBanner.AbsolutePosition - host.AbsolutePosition
				if goal ~= flyerMove.Goal then
					flyerMove.To(goal)
				end
			end
			if step == 1 and clock >= expandAt then
				step = 2
				panelExtent.To(Vector2.new(wideWidth, if hasProgress then 94 else 76))
				motion(titleText, "Position", px(72, titleText.Position.Y.Offset), 13)
				motion(subText, "Position", px(72, 43), 11)
				motion(titleText, "TextTransparency", 0, 11)
				motion(subText, "TextTransparency", 0, 9)
				motion(rail, "BackgroundTransparency", 0.2, 10)
				motion(fill, "BackgroundTransparency", 0, 10)
			end
			if step == 2 then
				local progress, index = loadingAt(clock - progressAt)
				filled.To(progress)
				if #messages > 1 and index ~= messageIndex then
					messageIndex = index
					motion(subText, "TextTransparency", 1, 55)
					task.delay(0.08, function()
						if step == 2 and not ended then
							subText.Text = messages[messageIndex]
							subText.Position = px(72, 47)
							motion(subText, "Position", px(72, 43), 24)
							motion(subText, "TextTransparency", 0, 24)
						end
					end)
				end
				if clock >= endAt then
					leave()
				end
			end
			if step == 3 and clock >= endAt + (if expands and visibleAfterIntro then 0.38 else 0) then
				reveal()
			end
		end)
	end

	local function setVisible(value: boolean, withPill: boolean)
		if destroyed then
			return
		end
		if introStop or not launched then
			visibleAfterIntro = value
			return
		end
		if show.Open == value then
			return
		end
		closePopover()
		hideTooltip()
		modal.Visible = value
		if value then
			pillShow.Hide()
			show.Show()
		else
			local focused = UserInputService:GetFocusedTextBox()
			if focused and focused:IsDescendantOf(root) then
				focused:ReleaseFocus()
			end
			show.Hide()
			if withPill or UserInputService.PreferredInput == Enum.PreferredInput.Touch then
				pillShow.Show()
			end
		end
	end
	function self.SetVisible(_: any, value: boolean)
		setVisible(value, false)
	end
	function self.IsVisible(_: any): boolean
		return show.Open
	end
	function self.Toggle(_: any)
		if introStop then
			if introSkip then
				introSkip()
			end
			return
		end
		setVisible(not show.Open, false)
	end
	function self.SetToggleKey(_: any, key: Enum.KeyCode)
		toggleKey = key
		self.Changed()
	end
	function self.SetTitle(_: any, value: string)
		titleLabel.Text = value
		pillLabel.Text = value
	end
	topButton("minus", UDim2.new(1, -76, 0, 12), "Minimize", function()
		setVisible(false, true)
	end)
	topButton("x", UDim2.new(1, -42, 0, 12), "Close", function()
		self:Dialog({
			Title = `Close {titleLabel.Text}?`,
			Description = `This removes the window. To only hide it, press {toggleKey.Name}.`,
			Buttons = {
				{ Title = "Cancel" },
				{
					Title = "Close",
					Variant = "Danger",
					Callback = function()
						self:Destroy()
					end,
				},
			},
		})
	end)

	function self.GetConfig(_: any): { [string]: any }
		local result = {}
		for flag, element in self.Flags :: { [string]: any } do
			if element.Get then
				local value = element.Value
				local save = element.Save :: ((any) -> any)?
				if save then
					value = save(value)
				end
				result[flag] = value
			end
		end
		return result
	end
	local storage: Storage? = options.Storage
	local folder: string = options.Folder or options.Title or "Argon"
	local activeConfig = "default"
	local autoSave = options.AutoSave == true
	local loading = false
	local pendingSave = false
	local saveToken = 0

	function self.LoadConfig(_: any, config: { [string]: any }, silent: boolean?): { string }
		local failed = {}
		loading = true
		for flag, value in config do
			local element = self.Flags[flag]
			if element and element.Set then
				local ok = pcall(function()
					local load = element.Load :: ((any) -> any)?
					local set = element.Set :: (any, any, boolean?) -> ()
					set(element, if load then load(value) else value, silent)
				end)
				if not ok then
					table.insert(failed, flag)
				end
			end
		end
		loading = false
		return failed
	end
	function self.Export(_: any): string
		local colors = {}
		for name, color in theme do
			if color ~= Themes.Dark[name] then
				colors[name] = "#" .. color:ToHex()
			end
		end
		return HttpService:JSONEncode({
			version = CONFIG_VERSION,
			toggleKey = toggleKey.Name,
			theme = colors,
			flags = self:GetConfig(),
		})
	end
	function self.Import(_: any, json: string, silent: boolean?): (boolean, string?)
		local ok, data = pcall(HttpService.JSONDecode, HttpService, json)
		if not ok or type(data) ~= "table" or type(data.flags) ~= "table" then
			return false, "This isn't a valid config"
		end
		if type(data.version) ~= "number" or data.version > CONFIG_VERSION then
			return false, "This config was made with a newer version"
		end
		if type(data.theme) == "table" then
			local colors = table.clone(Themes.Dark)
			for name, value in data.theme do
				local valid, color = pcall(Color3.fromHex, value)
				if valid and colors[name] then
					colors[name] = color
				end
			end
			for name, color in colors do
				theme[name] = color
			end
			refreshTheme()
		end
		if type(data.toggleKey) == "string" then
			local valid, key = pcall(function()
				return (Enum.KeyCode :: any)[data.toggleKey]
			end)
			if valid then
				toggleKey = key
			end
		end
		local failed = self:LoadConfig(data.flags, silent)
		if #failed > 0 then
			return true, "Skipped: " .. table.concat(failed, ", ")
		end
		return true, nil
	end

	local function pathOf(name: string): string
		return `{folder}/{name}.json`
	end
	local function readable(contents: any): boolean
		if type(contents) ~= "string" then
			return false
		end
		local ok, data = pcall(HttpService.JSONDecode, HttpService, contents)
		return ok and type(data) == "table" and type(data.flags) == "table"
	end
	local function read(path: string): string?
		if not storage then
			return nil
		end
		local ok, contents = pcall(storage.Read, path)
		return if ok and type(contents) == "string" then contents else nil
	end
	function self.CanSave(_: any): boolean
		return storage ~= nil
	end
	function self.Save(_: any, name: string?): (boolean, string?)
		if not storage then
			return false, "No Storage was set on this window"
		end
		local clean, problem = cleanName(name or activeConfig)
		if not clean then
			return false, problem
		end
		local target = storage
		local path = pathOf(clean)
		local contents = self:Export()
		local ok, message = pcall(function()
			if target.MakeFolder then
				local current = ""
				for part in string.gmatch(folder, "[^/]+") do
					current = if current == "" then part else current .. "/" .. part
					target.MakeFolder(current)
				end
			end
			local previous = read(path)
			if previous and previous ~= contents and readable(previous) then
				target.Write(path .. ".bak", previous)
			end
			target.Write(path, contents)
		end)
		if not ok then
			return false, tostring(message)
		end
		if read(path) ~= contents then
			return false, "The file didn't save correctly"
		end
		activeConfig = clean
		pendingSave = false
		return true, nil
	end
	function self.Load(_: any, name: string?, silent: boolean?): (boolean, string?)
		if not storage then
			return false, "No Storage was set on this window"
		end
		local clean, problem = cleanName(name or activeConfig)
		if not clean then
			return false, problem
		end
		local path = pathOf(clean)
		local contents = read(path)
		local backup = read(path .. ".bak")
		if not contents and not backup then
			return false, `There's no config called "{clean}"`
		end
		if contents and not readable(contents) then
			contents = nil
		end
		if not contents and not readable(backup) then
			return false, "The file is damaged"
		end
		if pendingSave and clean ~= activeConfig then
			self:Save()
		end
		saveToken += 1
		pendingSave = false
		local ok, message = self:Import((contents or backup) :: string, silent)
		if ok then
			activeConfig = clean
		end
		return ok, message
	end
	function self.ListConfigs(_: any): { string }
		local names = {}
		if storage and storage.List then
			local ok, files = pcall(storage.List, folder)
			if ok and type(files) == "table" then
				for _, file in files do
					local name = string.match(tostring(file), "([^/\\]+)%.json$")
					if name and not table.find(names, name) then
						table.insert(names, name)
					end
				end
			end
		end
		table.sort(names)
		return names
	end
	function self.DeleteConfig(_: any, name: string): (boolean, string?)
		if not storage or not storage.Delete then
			return false, "This Storage can't delete files"
		end
		local clean, problem = cleanName(name)
		if not clean then
			return false, problem
		end
		local path = pathOf(clean)
		local delete = storage.Delete :: (string) -> ()
		if not read(path) then
			return false, `There's no config called "{clean}"`
		end
		local ok, message = pcall(function()
			delete(path)
			if read(path .. ".bak") then
				delete(path .. ".bak")
			end
		end)
		if clean == activeConfig then
			saveToken += 1
			pendingSave = false
		end
		return ok, if ok then nil else tostring(message)
	end
	function self.Changed()
		if loading or not autoSave or not storage or destroyed then
			return
		end
		pendingSave = true
		saveToken += 1
		local token = saveToken
		task.delay(1, function()
			if token == saveToken and pendingSave and not destroyed then
				local ok, message = self:Save()
				if not ok then
					warn(`[Argon] Auto save failed: {message}`)
				end
			end
		end)
	end
	function self.SetAutoSave(_: any, enabled: boolean)
		autoSave = enabled
		if enabled then
			self.Changed()
		end
	end
	function self.BuildConfigSection(page: any, value: any): any
		local sectionOptions = if type(value) == "string" then { Title = value } else value or { Title = "Configs" }
		local section = page:AddSection(sectionOptions)
		local disabled = storage == nil
		if disabled then
			section:AddLabel({ Text = "Saving isn't available here", Icon = "info", Muted = true })
		end
		local saved = section:AddDropdown({ Title = "Saved", Options = self:ListConfigs(), Placeholder = "None", Search = true, Disabled = disabled })
		local box = section:AddTextbox({ Title = "Name", Placeholder = "default", MaxLength = 40, Disabled = disabled })
		local function refresh(name: string?)
			saved:SetOptions(self:ListConfigs())
			saved:Set(name)
		end
		local function report(ok: boolean, title: string, message: string?)
			Library:Notify({ Title = if ok then title else "That didn't work", Description = message, Type = if ok then "Success" else "Error", Duration = 3 })
		end
		local buttons = {
			{
				Title = "Save",
				Variant = "Primary",
				Callback = function()
					local name = if box.Value ~= "" then box.Value else saved.Value or activeConfig
					local ok, message = self:Save(name)
					if ok then
						refresh(activeConfig)
						box:Set("")
					end
					report(ok, `Saved "{activeConfig}"`, message)
				end,
			},
			{
				Title = "Load",
				Callback = function()
					if not saved.Value then
						report(false, "", "Pick a saved config first")
						return
					end
					local ok, message = self:Load(saved.Value)
					report(ok, `Loaded "{activeConfig}"`, message)
				end,
			},
		}
		if disabled then
			return section
		end
		section:AddButtonRow(buttons)
		if storage and storage.Delete then
			section:AddButton({
				Title = "Delete",
				Variant = "Danger",
				Confirm = true,
				Callback = function()
					local name = saved.Value
					if not name then
						report(false, "", "Pick a saved config first")
						return
					end
					local ok, message = self:DeleteConfig(name)
					refresh(nil)
					report(ok, `Deleted "{name}"`, message)
				end,
			})
		end
		section:AddToggle({
			Title = "Auto save",
			Description = "Saves a second after you change something",
			Default = autoSave,
			Callback = function(enabled)
				self:SetAutoSave(enabled)
			end,
		})
		return section
	end

	table.insert(connections, UserInputService.InputBegan:Connect(function(event)
		if event.KeyCode == toggleKey and not listeningKeybind and not UserInputService:GetFocusedTextBox() then
			self:Toggle()
		end
	end))
	table.insert(connections, host:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		local fit = fitted()
		setExtent(fit, true)
		setOrigin(if moved then clampOrigin(origin, fit) else (screen() - fit) / 2, true)
		layoutToasts()
	end))

	function self.Destroy(_: any)
		if destroyed then
			return
		end
		if pendingSave and autoSave then
			self:Save()
		end
		if introStop then
			introStop()
		end
		closePopover()
		hideTooltip()
		for _, connection in connections do
			connection:Disconnect()
		end
		local index = table.find(windows, self)
		if index then
			table.remove(windows, index)
		end
		for _, element in self.Flags :: { [string]: any } do
			local cleanup = element.Cleanup :: (() -> ())?
			if cleanup then
				cleanup()
			end
		end
		for _, entry in registry do
			local cleanup = entry.Element.Cleanup :: (() -> ())?
			if cleanup then
				cleanup()
			end
		end
		show.Hide(function()
			root:Destroy()
		end)
		destroyed = true
		releaseKey()
		pill:Destroy()
		run(options.OnClose)
	end

	local fit = fitted()
	setExtent(fit, true)
	setOrigin((screen() - fit) / 2, true)
	table.insert(windows, self)
	task.defer(function()
		if destroyed then
			return
		end
		launched = true
		if not visibleAfterIntro and unlocked then
			modal.Visible = false
		elseif options.Intro == false and not unlocked then
			(self :: any):PlayIntro({ Duration = 1.2, Progress = false })
		elseif options.Intro == false then
			show.Show()
		else
			(self :: any):PlayIntro()
		end
	end)
	return self
end

function Library.Destroy(_: any)
	for _, window in table.clone(windows) do
		window:Destroy()
	end
	table.clear(toasts)
	for _, spring in springs do
		spring.dead = true
	end
	table.clear(springIndex)
	if layers then
		layers.Gui:Destroy()
		layers = nil
	end
	preferredParent = nil
end

return Library :: Library
