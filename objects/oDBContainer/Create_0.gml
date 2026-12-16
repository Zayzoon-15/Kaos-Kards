//Set Scissor Value
scissorStuct = {x:0,y:0,w:0,h:0};
updateScissorValue = function()
{
    scissorStuct = {
        x : (SCREEN_WIDTH/2)-(bbox_left+160), //MAGIC NUMBERS ONCE MORE MWAHAHAHAHA >:D
        y : bbox_top,
        w : bbox_right - bbox_left,
        h : bbox_bottom - bbox_top
    }
}
updateScissorValue();

//Sorting Funcs
sorting = {
    
    type : {
        ascend : function(_current, _next)
        {
            //Group By Type
            if _current.type != _next.type {
                return _current.type - _next.type;
            }
            
            if struct_exists(_current,"genre") and struct_exists(_next,"genre")
            {
                if _current.genre != _next.genre return _current.genre - _next.genre;
            }
            
            //Change By Placement Id
            return _current.placementId - _next.placementId;
        },
        
        descend : function(_current, _next)
        {
            //Group By Type
            if _current.type != _next.type {
                return _next.type - _current.type;
            }
            
            if struct_exists(_current,"genre") and struct_exists(_next,"genre")
            {
                if _current.genre != _next.genre return _next.genre - _current.genre;
            }
        
            //Change By Placement Id
            return _current.placementId - _next.placementId;
        },
    },
    
    date : {
        ascend : function(_current, _next)
        {
            return _current.date - _next.date;
        },
        
        descend : function(_current, _next)
        {
            return _next.date - _current.date;
        },
    },
    
    alphabetical : {
        ascend : function(_left = 0,_right = 0)
        {
            if _left.name < _right.name
            {
                return -1;
            } else if _left.name > _right.name
            {
                return 1;
            } else return 0;
        },
        
        descend : function(_left = 0,_right = 0)
        {
            if _left.name > _right.name
            {
                return -1;
            } else if _left.name < _right.name
            {
                return 1;
            } else return 0;
        },
    },

    
}

//Types
types = {
    all : 0,
    favs : 1,
    action : 2,
    dice : 3,
    kaos : 4
}

//Current
currentSort = sorting.type;
currentType = types.all;
ascendOrder = true;

//Seperation
maxScroll = 0;

//Search
searchText = "";

//Create Cards
createCards = function(_sortFunc = currentSort,_types = currentType)
{
    //Destroy Cards
    instance_destroy(oDBCard);
    
    //Set Current Vars
    currentSort = _sortFunc;
    currentType = _types;
    
    //Position
    var _startPos = new Vector2(bbox_left - 36, bbox_top + 120); //MAGIC NUMBERS I DONT CARE RAAAAAAAAAAAHHHH
    var _gap = new Vector2(sprite_get_width(sCardBlank)*1.15,sprite_get_height(sCardBlank)*1.15);
    
    //Row
    var _maxRow = 10;
    var _row = 0;
    var _rowId = 0;
    
    //Get Target Types
    var _allCards = cardsGetNames("all");
    switch (_types) {
        
    	case types.action:
            _allCards = cardsGetNames(CardsAction);
        break;
    
    	case types.dice:
            _allCards = cardsGetNames(CardsDice);
        break;
    
    	case types.kaos:
            _allCards = cardsGetNames(CardsKaos);
        break;
    
        case types.favs:
            var _favCards = [];
            for (var i = 0; i < array_length(_allCards); i++) {
                //Get Card
                var _info = undefined;
                if struct_exists(static_get(CardsAction),_allCards[i]) then _info = struct_get_variable(static_get(CardsAction),_allCards[i]);
                if struct_exists(static_get(CardsDice),_allCards[i]) then _info = struct_get_variable(static_get(CardsDice),_allCards[i]);
                if struct_exists(static_get(CardsKaos),_allCards[i]) then _info = struct_get_variable(static_get(CardsKaos),_allCards[i]);
                
                if array_contains(global.favCards,_info)
                {
                    array_push(_favCards,_allCards[i]);
                }
            }
            _allCards = _favCards;
        break;
    }
    
    //Remove Cards That Are Not In Full Deck
    var _fullDeck = [];
    for (var i = 0; i < array_length(_allCards); i++) {
        //Get Card
        var _info = undefined;
        if struct_exists(static_get(CardsAction),_allCards[i]) then _info = struct_get_variable(static_get(CardsAction),_allCards[i]);
        if struct_exists(static_get(CardsDice),_allCards[i]) then _info = struct_get_variable(static_get(CardsDice),_allCards[i]);
        if struct_exists(static_get(CardsKaos),_allCards[i]) then _info = struct_get_variable(static_get(CardsKaos),_allCards[i]);
        
        //Remove Card
        if array_contains(global.playerFullDeck,_info)
        {
            array_push(_fullDeck,_allCards[i]);
        }
    }
    _allCards = _fullDeck;

    //Get Cards
    var _cards = [];
    for (var i = 0; i < array_length(_allCards); i++) {
        
        //Get Card
        var _info = undefined;
        if struct_exists(static_get(CardsAction),_allCards[i]) then _info = struct_get_variable(static_get(CardsAction),_allCards[i]);
        if struct_exists(static_get(CardsDice),_allCards[i]) then _info = struct_get_variable(static_get(CardsDice),_allCards[i]);
        if struct_exists(static_get(CardsKaos),_allCards[i]) then _info = struct_get_variable(static_get(CardsKaos),_allCards[i]);
        
        //Get Searched Cards
        var _addCard = true;
        if searchText != ""
        {
            var _name = string_upper(_info.name);
            _addCard = string_contains(_name,searchText);
        }
        
        //Put In Array
        if _addCard then array_push(_cards,_info);
    }
    
    //Sort Cards
    if _sortFunc != undefined
    {
        var _func = ascendOrder ? _sortFunc.ascend : _sortFunc.descend;
        array_sort(_cards, _func);
    }
    
    //Create Cards
    var _inst = noone;
    for (var i = 0; i < array_length(_cards); i++) {
        
        //Get Row
        _rowId ++;
        if _rowId > _maxRow
        {
            _row ++;
            _rowId = 1;
        }
        
        //Get Position
        var _xPos = _startPos.x + (_rowId * _gap.x);
        var _yPos = _startPos.y + (_row * _gap.y);
        
        //Create Card
        _inst = instance_create_layer(_xPos,_yPos,"Cards",oDBCard,{
            info : _cards[i]
        });	
        _inst.x = _startPos.x;
        _inst.image_angle = -90;
        //_inst.y = _startPos.y;
    }   
    
    //Max Scroll
    maxScroll = _inst != noone ? _inst.bbox_bottom - _startPos.y - (2.6 * _gap.y) : 0;
    
}
createCards();



//Scroll
scroll = 0;
scrollVel = 0;

//Mobile
mobileTouch = false;
mobileTouchLast = 0;
mobileTouchVel = 0;
mobileCanDrag = true;

#region Scroll Tuning

scrollFriction = 0.88; //How Quickly Momentum Slows Down | Big = Stops Faster  Small = Glides Longer
scrollMaxVel = 70; //Max Speed

//PC
pcScrollStep = 5; //How Far The List Moves | Big = More sensitive
pcScrollMomentum = 12; //How Much Velocity Is Added On Mouse | Big = Wheel Flick Glides Further

//Mobile
mobileScrollDrag = 1.4; //Multiplier For Drag Movement | Big = Faster  Small = Slower

#endregion