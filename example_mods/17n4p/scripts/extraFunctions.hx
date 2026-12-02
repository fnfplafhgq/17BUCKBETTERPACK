import psychlua.FunkinLua;
import flixel.text.FlxTextFormat;
import backend.CoolUtil;

FunkinLua.customFunctions.set('setTextPartColor', function(tag:String = '', color:String = 'FFFFFF', textToChange:String = '') {
    if (!game.modchartTexts.exists(tag)) {
        FunkinLua.luaTrace('setTextPartColor: Couldnt find object: ' + tag, false, false, FlxColor.RED);
        return;
    }
    var text = game.modchartTexts.get(tag);
    var changingText = text.text.toLowerCase();
    var texto = textToChange.toLowerCase();
    var apariciones = changingText.split(texto).length-1;
    
    if (apariciones < 1) {
        FunkinLua.luaTrace('setTextPartColor: apariciones menor a 1 en: ' + tag, false, false, FlxColor.RED);
        return;
    }
    var newFormat:FlxTextFormat = new FlxTextFormat(CoolUtil.colorFromString(color), text._defaultFormat.bold, text._defaultFormat.italic, text._defaultFormat.underline);

    var aStartIndex:Int = 0;
    for (i in 0...apariciones) {
        var startIndex = changingText.indexOf(texto, aStartIndex);
        text.addFormat(newFormat, startIndex, startIndex+textToChange.length);
        aStartIndex = changingText.indexOf(texto, aStartIndex)+textToChange.length;
    }
});

FunkinLua.customFunctions.set('removeAllTextPartColor', function(tag:String = '') {
    if (!game.modchartTexts.exists(tag)) {
        FunkinLua.luaTrace('setTextPartColor: Couldnt find object: ' + tag, false, false, FlxColor.RED);
        return;
    }
    var text = game.modchartTexts.get(tag);
    text.clearFormats();
});