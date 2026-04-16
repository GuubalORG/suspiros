# 1. Definir la firma solo si no ha sido definida antes
$typeName = "Win32.Win32Console"
if (-not ([System.Management.Automation.PSTypeName]$typeName).Type) {
    $Signature = @"
    using System;
    using System.Runtime.InteropServices;

    namespace Win32 {
        public class Win32Console {
            [DllImport("kernel32.dll", SetLastError = true)]
            public static extern IntPtr GetStdHandle(int nStdHandle);

            [DllImport("kernel32.dll", SetLastError = true)]
            public static extern bool GetConsoleScreenBufferInfo(IntPtr hConsoleOutput, out CONSOLE_SCREEN_BUFFER_INFO lpConsoleScreenBufferInfo);

            public struct COORD { public short X; public short Y; }
            public struct SMALL_RECT { public short Left; public short Top; public short Right; public short Bottom; }
            public struct CONSOLE_SCREEN_BUFFER_INFO {
                public COORD dwSize;
                public COORD dwCursorPosition;
                public short wAttributes;
                public SMALL_RECT srWindow;
                public COORD dwMaximumWindowSize;
            }
        }
    }
"@
    Add-Type -TypeDefinition $Signature
}

$script:CurrentErrorState = $false
$Suspiros = @( # Frases enteras
	"...¿de verdad?",
	"Inténtalo otra vez, pero con ganas.",
	"Venga ya, ¿Te has vuelto a equivocar?",
	"Tanto copiar de StackOverflow se te ha olvidado escribir, eh?",
	"Sin comentarios.",
	"Venga tío que tú puedes para el siglo que viene lo consigues.",
	"No entiendo",
	"Y una polla",
	"GuubalORG estaría decepcionado",
	"A ver que es PowerShell tampoco es tan complicado",
	"A este punto ya cambia tu cerebro por GitHub",
	"Mira quién resuelve sus dudas con la IA de Reddit",
	"¿Pero qué haces?",
	"Pim pam pum bocadillo con atún (ni idea a qué te refieres)",
	"Ha sido el lag, ¿verdad?",
	"Está fuerte el viento, eh?",
	"No sé cuántas veces has fallado pero si pudiese contar...",
	"A que adivino, ni has leído el error y piensas que yo me he equivocado.",
	"Qué?",
	"Cómo?",
	"???",
	"Pues qué quieres que le haga, buena suerte",
	"Y mira que PowerShell es fácil, eh",
	"Deja TikTok ya por favor.",
	"No has aceptado los terminos y condiciones",
	"Pero de qué hablas?",
	"No soy un chatbot, eh",
	"¿Has probado a encender el monitor?",
    "Me he quedado sin RAM intentando entender eso.",
    "ERROR 404: Talento no encontrado.",
    "Vuelve a Scratch, ahí no hay sintaxis.",
    "¿Esto es un test de Turing? Porque has suspendido.",
    "Ese comando no lo conoce ni Microsoft.",
    "Tranquilo, la jubilación está cerca.",
    "He visto impresoras con más sentido común.",
    "Dime que te has sentado encima del teclado, por favor.",
    "Ctrl + C, Ctrl + V y a rezar, ¿no?",
    "Mi procesador está llorando.",
    "¿Estás escribiendo con los codos?",
    "System.NullReferenceException: Brain not found.",
    "Igual el problema es la silla (Error de capa 8)." -- xd
)
$script:CurrentSigh = ""

$Sujetos = @( # Iniciadores de frases
    "Tu código",
    "Ese comando",
    "Tu cerebro",
    "La terminal",
    "PowerShell",
    "Ese copy-paste",
    "Tu lógica",
    "El script",
    "La sintaxis",
    "Tu PC"
)

$Complementos = @( # finalizadores
    "un desastre absoluto",
    "un error con patas",
    "algo escrito con los pies",
    "una mala decisión",
    "un experimento fallido",
    "una broma de mal gusto",
    "un bug consciente",
    "una tragedia informática",
    "un tutorial mal seguido",
    "un meme roto"
)

$Intensificadores = @( # verbo complementario
    "seriamente",
    "literalmente",
    "honestamente",
    "tristemente",
    "dolorosamente"
)

$VerbosNormales = @("es", "parece") # verbo
$VerbosEspeciales = @("funciona como", "huele a", "se comporta como", "da vibes de", "simula ser", "intenta ser") # verbos específicos

$script:LastSigh = ""

function Get-RandomDantePhrase {
    $sujeto = Get-Random $Sujetos
    $comp = Get-Random $Complementos

    if ((Get-Random -Minimum 0 -Maximum 100) -lt 50) {
        $verbo = Get-Random $VerbosNormales

        if ((Get-Random -Minimum 0 -Maximum 100) -lt 30) {
            $int = Get-Random $Intensificadores
            return "$sujeto $verbo $int $comp."
        }

        return "$sujeto $verbo $comp."
    } else {
        $verbo = Get-Random $VerbosEspeciales
        return "$sujeto $verbo $comp."
    }
}

do {
    if ((Get-Random -Minimum 0 -Maximum 100) -lt 40) {
        $new = Get-RandomDantePhrase
    } else {
        $new = Get-Random $Suspiros
    }
} while ($new -eq $script:LastSigh)

$script:LastSigh = $new
$script:CurrentSigh = $new

$Images = @{
    "dante" = @(
        " \___  ",
        "╱    \ ",
        "|() ()│",
        "╲_\/_/ "
    )
	"danteError" = @(
        " \___  ",
        "╱    \ ",
        "│── ──│",
        "╲_\/_/ "
    )
    "Guubal" = @(
        " GGGGGG ",
        "GG      ",
        "GG   GGG",
        " GGGGGG "
    )
    "danteBanner" = @(
        "DDDDd    AAAA   Nn  N  tTTTt  eEEE",
        "DD   d  A    A  N n N    T    Eeee",
        "DD   d  AaaaaA  N  nN    T    E   ",
        "DDDDd   A    A  N   n    T    eEEE"
    )
}

function renderImg([string]$list, [int]$X, [int]$Y, [ConsoleColor]$fore) {
    for ($i = 0; $i -le $Images[$list].Count - 1; $i++) {
        SetCursorPosition $X ($Y + $i)
        Write-Host $Images[$list][$i] -ForegroundColor $fore
    }
}

# 2. Asegurarnos de obtener el TIPO, no un array, más fácil
$ConsoleAPI = [Win32.Win32Console]
$hOut = $ConsoleAPI::GetStdHandle(-11)

# 3. Función de dibujo/render
function dante([bool]$Error) {
    Clear-Host
    $w = [Console]::WindowWidth
    $borderColor = if ($Error) { "Yellow" } else { "Red" }

    SetCursorPosition 1 0
    Write-Host "╭" -NoNewLine -ForegroundColor $borderColor
    Write-Host ("─" * ($w - 4)) -NoNewLine -ForegroundColor $borderColor
    Write-Host "╮" -ForegroundColor $borderColor
    for ($i = 1; $i -le 18; $i++) {
        SetCursorPosition 1 $i
        Write-Host "│" -ForegroundColor $borderColor
        SetCursorPosition ($w - 2) $i
        Write-Host "│" -ForegroundColor $borderColor
    }
    SetCursorPosition 1 19
    Write-Host "╰" -NoNewLine -ForegroundColor $borderColor
    Write-Host ("─" * ($w - 4)) -NoNewLine -ForegroundColor $borderColor
    Write-Host "╯" -ForegroundColor $borderColor

    if ($Error) {renderImg "danteError" 5 2 "Yellow"} else {renderImg "dante" 5 2 "Cyan"}
    renderImg "danteBanner" 18 2 "Cyan"
    renderImg "Guubal" 5 14 "Red"
    
    SetCursorPosition 14 16
    Write-Host "uubal" -ForegroundColor "Gray"

    if ($Error) { 
        SetCursorPosition 5 6
        # Aniquilar todo rastro de frases largas anteriores
        Write-Host (" " * ($w - 10)) -NoNewLine 
        SetCursorPosition 5 6
        Write-Host ($script:CurrentSigh) -ForegroundColor Gray -NoNewLine
    }
    SetCursorPosition 0 ([Console]::WindowHeight - 2)
}

function SetCursorPosition($x, $y) {
    try {
        if ($x -ge 0 -and $y -ge 0 -and $x -lt [Console]::WindowWidth -and $y -lt [Console]::WindowHeight) {
            [Console]::SetCursorPosition($x, $y)
        }
    } catch { }
}

$lastWidth = [Console]::WindowWidth
$buffer = ""

dante $script:CurrentErrorState
Write-Host "Dante >> " -NoNewLine

# --- Bucle Principal ---
while ($true) {
    $info = New-Object Win32.Win32Console+CONSOLE_SCREEN_BUFFER_INFO
    if ($ConsoleAPI::GetConsoleScreenBufferInfo($hOut, [ref]$info)) {
        $currentWidth = ($info.srWindow.Right - $info.srWindow.Left + 1)
        if ($currentWidth -ne $lastWidth) {
            $lastWidth = $currentWidth
            dante $script:CurrentErrorState 
            Write-Host "Dante >> $buffer" -NoNewLine
        }
    }

    if ([Console]::KeyAvailable) {
        $key = [Console]::ReadKey($true)
        if ($key.Key -eq "Enter") {
            Write-Host ""
            $cmd = $buffer.Trim()
            if ($cmd -eq "exit") { break }
            
            if (-not [string]::IsNullOrEmpty($cmd)) {
                try { 
                    Invoke-Expression $cmd 
                    $script:CurrentErrorState = $false 
                } catch {
                    # LÓGICA DE HUMILLACIÓN SEMANTICAMENTE CORRECTA IA (no es LLM es SEO)
                    if ((Get-Random -Minimum 0 -Maximum 100) -lt 45) {
                        $script:CurrentSigh = Get-RandomDantePhrase
                    } else {
                        $script:CurrentSigh = Get-Random $Suspiros
                    }
                    $script:CurrentErrorState = $true 
                    Write-Host "Error: $_" -ForegroundColor DarkRed
                    Write-Host "Presiona cualquier tecla para recibir tu sentencia..." -ForegroundColor Gray
                    [Console]::ReadKey($true) > $null
                    dante $True
                }
            }
            $buffer = ""
            Write-Host "Dante >> " -NoNewLine
        } 
        elseif ($key.Key -eq "Backspace") {
            if ($buffer.Length -gt 0) {
                $buffer = $buffer.Substring(0, $buffer.Length - 1)
                [Console]::CursorLeft -= 1
                Write-Host " " -NoNewLine
                [Console]::CursorLeft -= 1
            }
        }
        else {
            $buffer += $key.KeyChar
            Write-Host $key.KeyChar -NoNewLine
        }
    }
    Start-Sleep -Milliseconds 30
}
