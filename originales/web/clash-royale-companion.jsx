import React, { useState, useEffect } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card';
import { 
  Crown, 
  Sword, 
  Shield, 
  Calculator, 
  Trophy, 
  Star,
  Users,
  TrendingUp,
  Clock,
  Target,
  Zap,
  Heart,
  Plus,
  Minus,
  RotateCcw,
  Save,
  Download,
  Upload,
  Settings,
  BarChart3
} from 'lucide-react';

const ClashRoyaleCompanion = () => {
  const [activeTab, setActiveTab] = useState('deck-builder');
  const [playerStats, setPlayerStats] = useState({
    trophies: 5200,
    level: 13,
    wins: 1247,
    losses: 892,
    donations: 15420
  });
  
  const [currentDeck, setCurrentDeck] = useState([]);
  const [upgradeCalc, setUpgradeCalc] = useState({
    cardLevel: 1,
    targetLevel: 13,
    rarity: 'common'
  });

  // Base de datos de cartas simplificada
  const cards = {
    troops: [
      { name: 'Knight', cost: 3, rarity: 'common', type: 'troop', hp: 1344, damage: 162 },
      { name: 'Archers', cost: 3, rarity: 'common', type: 'troop', hp: 125, damage: 67 },
      { name: 'Giant', cost: 5, rarity: 'rare', type: 'troop', hp: 3275, damage: 211 },
      { name: 'Wizard', cost: 5, rarity: 'rare', type: 'troop', hp: 598, damage: 169 },
      { name: 'Mini P.E.K.K.A', cost: 4, rarity: 'rare', type: 'troop', hp: 1129, damage: 598 },
      { name: 'Hog Rider', cost: 4, rarity: 'rare', type: 'troop', hp: 1408, damage: 189 },
      { name: 'Baby Dragon', cost: 4, rarity: 'epic', type: 'troop', hp: 1008, damage: 113 },
      { name: 'Prince', cost: 5, rarity: 'epic', type: 'troop', hp: 1615, damage: 313 }
    ],
    spells: [
      { name: 'Fireball', cost: 4, rarity: 'rare', type: 'spell', damage: 572 },
      { name: 'Arrows', cost: 3, rarity: 'common', type: 'spell', damage: 243 },
      { name: 'Zap', cost: 2, rarity: 'common', type: 'spell', damage: 169 },
      { name: 'Lightning', cost: 6, rarity: 'epic', type: 'spell', damage: 864 }
    ],
    buildings: [
      { name: 'Cannon', cost: 3, rarity: 'common', type: 'building', hp: 870, damage: 96 },
      { name: 'Tesla', cost: 4, rarity: 'common', type: 'building', hp: 831, damage: 96 },
      { name: 'Inferno Tower', cost: 5, rarity: 'rare', type: 'building', hp: 1590, damage: '40-1100' }
    ]
  };

  const allCards = [...cards.troops, ...cards.spells, ...cards.buildings];

  // Costos de mejora por rareza
  const upgradeCosts = {
    common: {
      cards: [2, 4, 10, 20, 50, 100, 200, 400, 800, 1000, 2000, 5000],
      gold: [5, 20, 50, 150, 500, 1000, 2000, 4000, 8000, 10000, 20000, 50000]
    },
    rare: {
      cards: [2, 4, 10, 20, 50, 100, 200, 400, 800, 1000, 1000],
      gold: [50, 150, 500, 1000, 2000, 4000, 8000, 16000, 32000, 50000, 100000]
    },
    epic: {
      cards: [2, 4, 10, 20, 50, 100, 200, 400, 400],
      gold: [500, 1000, 2000, 4000, 8000, 16000, 32000, 64000, 100000]
    },
    legendary: {
      cards: [2, 4, 10, 20, 40, 80, 100],
      gold: [5000, 10000, 20000, 40000, 80000, 160000, 250000]
    }
  };

  const addCardToDeck = (card) => {
    if (currentDeck.length < 8) {
      setCurrentDeck([...currentDeck, { ...card, id: Date.now() }]);
    }
  };

  const removeCardFromDeck = (cardId) => {
    setCurrentDeck(currentDeck.filter(card => card.id !== cardId));
  };

  const calculateDeckStats = () => {
    if (currentDeck.length === 0) return { avgCost: 0, totalCost: 0 };
    const totalCost = currentDeck.reduce((sum, card) => sum + card.cost, 0);
    const avgCost = (totalCost / currentDeck.length).toFixed(1);
    return { avgCost, totalCost };
  };

  const calculateUpgradeCost = () => {
    const { cardLevel, targetLevel, rarity } = upgradeCalc;
    if (cardLevel >= targetLevel) return { cards: 0, gold: 0 };
    
    const costs = upgradeCosts[rarity];
    if (!costs) return { cards: 0, gold: 0 };
    
    let totalCards = 0;
    let totalGold = 0;
    
    for (let i = cardLevel - 1; i < Math.min(targetLevel - 1, costs.cards.length); i++) {
      totalCards += costs.cards[i];
      totalGold += costs.gold[i];
    }
    
    return { cards: totalCards, gold: totalGold };
  };

  const tabs = [
    { id: 'deck-builder', name: 'Constructor de Mazos', icon: Sword },
    { id: 'upgrade-calc', name: 'Calculadora de Mejoras', icon: Calculator },
    { id: 'battle-tracker', name: 'Historial de Batallas', icon: Trophy },
    { id: 'meta-analysis', name: 'Análisis del Meta', icon: TrendingUp },
    { id: 'clan-tools', name: 'Herramientas de Clan', icon: Users },
    { id: 'profile', name: 'Perfil de Jugador', icon: Star }
  ];

  const renderDeckBuilder = () => (
    <div className="space-y-6">
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <Card>
          <CardHeader>
            <CardTitle className="flex items-center gap-2">
              <Sword className="w-5 h-5 text-purple-500" />
              Tu Mazo Actual ({currentDeck.length}/8)
            </CardTitle>
          </CardHeader>
          <CardContent>
            <div className="grid grid-cols-4 gap-2 mb-4">
              {Array.from({ length: 8 }).map((_, i) => (
                <div 
                  key={i}
                  className={`aspect-square border-2 border-dashed rounded-lg flex items-center justify-center text-sm font-medium ${
                    currentDeck[i] 
                      ? 'bg-purple-50 border-purple-300 text-purple-700' 
                      : 'border-gray-300 text-gray-400'
                  }`}
                  onClick={() => currentDeck[i] && removeCardFromDeck(currentDeck[i].id)}
                >
                  {currentDeck[i] ? (
                    <div className="text-center cursor-pointer hover:bg-red-50">
                      <div className="font-bold">{currentDeck[i].cost}</div>
                      <div className="text-xs">{currentDeck[i].name.split(' ')[0]}</div>
                    </div>
                  ) : (
                    <Plus className="w-6 h-6" />
                  )}
                </div>
              ))}
            </div>
            <div className="bg-gray-50 p-3 rounded-lg">
              <div className="flex justify-between text-sm">
                <span>Costo Promedio: <span className="font-bold text-purple-600">{calculateDeckStats().avgCost}</span></span>
                <span>Costo Total: <span className="font-bold">{calculateDeckStats().totalCost}</span></span>
              </div>
            </div>
            <div className="flex gap-2 mt-4">
              <button 
                className="flex-1 bg-purple-500 text-white py-2 px-4 rounded-lg hover:bg-purple-600 flex items-center justify-center gap-2"
                onClick={() => setCurrentDeck([])}
              >
                <RotateCcw className="w-4 h-4" />
                Limpiar
              </button>
              <button className="flex-1 bg-green-500 text-white py-2 px-4 rounded-lg hover:bg-green-600 flex items-center justify-center gap-2">
                <Save className="w-4 h-4" />
                Guardar
              </button>
            </div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Cartas Disponibles</CardTitle>
          </CardHeader>
          <CardContent className="max-h-96 overflow-y-auto">
            <div className="space-y-4">
              <div>
                <h4 className="font-medium mb-2 text-orange-600">Tropas</h4>
                <div className="grid grid-cols-2 gap-2">
                  {cards.troops.map((card, i) => (
                    <button
                      key={i}
                      onClick={() => addCardToDeck(card)}
                      className="p-2 border rounded-lg hover:bg-purple-50 hover:border-purple-300 text-left"
                      disabled={currentDeck.length >= 8}
                    >
                      <div className="flex justify-between items-center">
                        <span className="text-sm font-medium">{card.name}</span>
                        <span className="text-purple-600 font-bold">{card.cost}</span>
                      </div>
                    </button>
                  ))}
                </div>
              </div>
              
              <div>
                <h4 className="font-medium mb-2 text-blue-600">Hechizos</h4>
                <div className="grid grid-cols-2 gap-2">
                  {cards.spells.map((card, i) => (
                    <button
                      key={i}
                      onClick={() => addCardToDeck(card)}
                      className="p-2 border rounded-lg hover:bg-blue-50 hover:border-blue-300 text-left"
                      disabled={currentDeck.length >= 8}
                    >
                      <div className="flex justify-between items-center">
                        <span className="text-sm font-medium">{card.name}</span>
                        <span className="text-blue-600 font-bold">{card.cost}</span>
                      </div>
                    </button>
                  ))}
                </div>
              </div>

              <div>
                <h4 className="font-medium mb-2 text-green-600">Edificios</h4>
                <div className="grid grid-cols-2 gap-2">
                  {cards.buildings.map((card, i) => (
                    <button
                      key={i}
                      onClick={() => addCardToDeck(card)}
                      className="p-2 border rounded-lg hover:bg-green-50 hover:border-green-300 text-left"
                      disabled={currentDeck.length >= 8}
                    >
                      <div className="flex justify-between items-center">
                        <span className="text-sm font-medium">{card.name}</span>
                        <span className="text-green-600 font-bold">{card.cost}</span>
                      </div>
                    </button>
                  ))}
                </div>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>
    </div>
  );

  const renderUpgradeCalculator = () => {
    const upgradeCost = calculateUpgradeCost();
    
    return (
      <div className="space-y-6">
        <Card>
          <CardHeader>
            <CardTitle className="flex items-center gap-2">
              <Calculator className="w-5 h-5 text-blue-500" />
              Calculadora de Mejoras
            </CardTitle>
          </CardHeader>
          <CardContent>
            <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
              <div>
                <label className="block text-sm font-medium mb-1">Nivel Actual</label>
                <select 
                  value={upgradeCalc.cardLevel}
                  onChange={(e) => setUpgradeCalc({...upgradeCalc, cardLevel: parseInt(e.target.value)})}
                  className="w-full p-2 border rounded-lg"
                >
                  {Array.from({length: 14}, (_, i) => (
                    <option key={i} value={i + 1}>{i + 1}</option>
                  ))}
                </select>
              </div>
              
              <div>
                <label className="block text-sm font-medium mb-1">Nivel Objetivo</label>
                <select 
                  value={upgradeCalc.targetLevel}
                  onChange={(e) => setUpgradeCalc({...upgradeCalc, targetLevel: parseInt(e.target.value)})}
                  className="w-full p-2 border rounded-lg"
                >
                  {Array.from({length: 14}, (_, i) => (
                    <option key={i} value={i + 1}>{i + 1}</option>
                  ))}
                </select>
              </div>
              
              <div>
                <label className="block text-sm font-medium mb-1">Rareza</label>
                <select 
                  value={upgradeCalc.rarity}
                  onChange={(e) => setUpgradeCalc({...upgradeCalc, rarity: e.target.value})}
                  className="w-full p-2 border rounded-lg"
                >
                  <option value="common">Común</option>
                  <option value="rare">Rara</option>
                  <option value="epic">Épica</option>
                  <option value="legendary">Legendaria</option>
                </select>
              </div>
            </div>

            <div className="bg-gradient-to-r from-blue-50 to-purple-50 p-6 rounded-xl">
              <h3 className="text-lg font-bold mb-4 text-center">Costo Total de Mejora</h3>
              <div className="grid grid-cols-2 gap-6">
                <div className="text-center">
                  <div className="text-3xl font-bold text-blue-600 mb-2">{upgradeCost.cards.toLocaleString()}</div>
                  <div className="text-sm text-gray-600">Cartas Necesarias</div>
                </div>
                <div className="text-center">
                  <div className="text-3xl font-bold text-yellow-600 mb-2">{upgradeCost.gold.toLocaleString()}</div>
                  <div className="text-sm text-gray-600">Oro Necesario</div>
                </div>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>
    );
  };

  const renderBattleTracker = () => (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Trophy className="w-5 h-5 text-yellow-500" />
            Historial de Batallas
          </CardTitle>
        </CardHeader>
        <CardContent>
          <div className="grid grid-cols-2 md:grid-cols-4 gap-4 mb-6">
            <div className="bg-green-50 p-4 rounded-lg text-center">
              <div className="text-2xl font-bold text-green-600">{playerStats.wins}</div>
              <div className="text-sm text-gray-600">Victorias</div>
            </div>
            <div className="bg-red-50 p-4 rounded-lg text-center">
              <div className="text-2xl font-bold text-red-600">{playerStats.losses}</div>
              <div className="text-sm text-gray-600">Derrotas</div>
            </div>
            <div className="bg-blue-50 p-4 rounded-lg text-center">
              <div className="text-2xl font-bold text-blue-600">{(playerStats.wins / (playerStats.wins + playerStats.losses) * 100).toFixed(1)}%</div>
              <div className="text-sm text-gray-600">Ratio Victoria</div>
            </div>
            <div className="bg-purple-50 p-4 rounded-lg text-center">
              <div className="text-2xl font-bold text-purple-600">{playerStats.trophies}</div>
              <div className="text-sm text-gray-600">Trofeos</div>
            </div>
          </div>
          
          <div className="space-y-3">
            <h4 className="font-medium">Batallas Recientes</h4>
            {[1,2,3,4,5].map(i => (
              <div key={i} className="flex items-center justify-between p-3 border rounded-lg">
                <div className="flex items-center gap-3">
                  <div className={`w-3 h-3 rounded-full ${i % 2 === 0 ? 'bg-green-500' : 'bg-red-500'}`}></div>
                  <span className="font-medium">{i % 2 === 0 ? 'Victoria' : 'Derrota'}</span>
                  <span className="text-sm text-gray-500">vs Jugador{i}</span>
                </div>
                <div className="text-sm text-gray-500">
                  <Clock className="w-4 h-4 inline mr-1" />
                  Hace {i}h
                </div>
              </div>
            ))}
          </div>
        </CardContent>
      </Card>
    </div>
  );

  const renderMetaAnalysis = () => (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <TrendingUp className="w-5 h-5 text-green-500" />
            Análisis del Meta Actual
          </CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-6">
            <div>
              <h4 className="font-medium mb-3">Cartas Más Populares</h4>
              <div className="space-y-2">
                {['Hog Rider', 'Wizard', 'Knight', 'Arrows', 'Giant'].map((card, i) => (
                  <div key={i} className="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
                    <span className="font-medium">{card}</span>
                    <div className="flex items-center gap-2">
                      <div className="w-24 bg-gray-200 rounded-full h-2">
                        <div 
                          className="bg-blue-500 h-2 rounded-full"
                          style={{ width: `${90 - i * 10}%` }}
                        ></div>
                      </div>
                      <span className="text-sm text-gray-600">{90 - i * 10}%</span>
                    </div>
                  </div>
                ))}
              </div>
            </div>

            <div>
              <h4 className="font-medium mb-3">Mazos Recomendados</h4>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                {['Ciclo de Hog', 'Giant Beatdown', 'Control de Mago'].map((deck, i) => (
                  <div key={i} className="p-4 border rounded-lg hover:shadow-md transition-shadow">
                    <h5 className="font-medium mb-2">{deck}</h5>
                    <p className="text-sm text-gray-600 mb-3">Win rate: {85 - i * 5}%</p>
                    <div className="flex flex-wrap gap-1">
                      {['Hog', 'Fireball', 'Ice Spirit', 'Cannon'].map((card, j) => (
                        <span key={j} className="px-2 py-1 bg-blue-100 text-blue-800 text-xs rounded">
                          {card}
                        </span>
                      ))}
                    </div>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </CardContent>
      </Card>
    </div>
  );

  const renderClanTools = () => (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Users className="w-5 h-5 text-orange-500" />
            Herramientas de Clan
          </CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-6">
            <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
              <div className="bg-orange-50 p-4 rounded-lg text-center">
                <div className="text-2xl font-bold text-orange-600">48/50</div>
                <div className="text-sm text-gray-600">Miembros</div>
              </div>
              <div className="bg-green-50 p-4 rounded-lg text-center">
                <div className="text-2xl font-bold text-green-600">{playerStats.donations}</div>
                <div className="text-sm text-gray-600">Donaciones</div>
              </div>
              <div className="bg-blue-50 p-4 rounded-lg text-center">
                <div className="text-2xl font-bold text-blue-600">45,000</div>
                <div className="text-sm text-gray-600">Trofeos Clan</div>
              </div>
            </div>

            <div>
              <h4 className="font-medium mb-3">Guerra de Clanes</h4>
              <div className="bg-gradient-to-r from-red-500 to-blue-500 p-4 rounded-lg text-white">
                <div className="flex justify-between items-center mb-2">
                  <span className="font-medium">Los Conquistadores vs Dragones Rojos</span>
                  <span className="text-sm">Día 2/4</span>
                </div>
                <div className="flex justify-between items-center">
                  <div className="text-center">
                    <div className="text-xl font-bold">1,847</div>
                    <div className="text-xs">Trofeos</div>
                  </div>
                  <div className="text-center">
                    <div className="text-sm">VS</div>
                  </div>
                  <div className="text-center">
                    <div className="text-xl font-bold">1,923</div>
                    <div className="text-xs">Trofeos</div>
                  </div>
                </div>
              </div>
            </div>

            <div>
              <h4 className="font-medium mb-3">Solicitudes Activas</h4>
              <div className="space-y-2">
                {['Giant', 'Wizard', 'Arrows'].map((card, i) => (
                  <div key={i} className="flex items-center justify-between p-3 border rounded-lg">
                    <div className="flex items-center gap-3">
                      <span className="font-medium">Jugador{i+1}</span>
                      <span className="text-sm text-gray-500">solicita {card}</span>
                    </div>
                    <button className="bg-green-500 text-white px-3 py-1 rounded text-sm hover:bg-green-600">
                      Donar
                    </button>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </CardContent>
      </Card>
    </div>
  );

  const renderProfile = () => (
    <div className="space-y-6">
      <Card>
        <CardHeader>
          <CardTitle className="flex items-center gap-2">
            <Star className="w-5 h-5 text-yellow-500" />
            Perfil de Jugador
          </CardTitle>
        </CardHeader>
        <CardContent>
          <div className="space-y-6">
            <div className="text-center">
              <div className="w-20 h-20 bg-gradient-to-r from-purple-500 to-blue-500 rounded-full mx-auto mb-4 flex items-center justify-center">
                <Crown className="w-10 h-10 text-white" />
              </div>
              <h3 className="text-xl font-bold">Rey Clasher</h3>
              <p className="text-gray-600">Arena 15 - Camino Real</p>
            </div>

            <div className="grid grid-cols-2 md:grid-cols-4 gap-4">
              <div className="text-center p-4 bg-yellow-50 rounded-lg">
                <Trophy className="w-8 h-8 mx-auto mb-2 text-yellow-600" />
                <div className="text-lg font-bold">{playerStats.trophies}</div>
                <div className="text-sm text-gray-600">Trofeos</div>
              </div>
              <div className="text-center p-4 bg-blue-50 rounded-lg">
                <Star className="w-8 h-8 mx-auto mb-2 text-blue-600" />
                <div className="text-lg font-bold">{playerStats.level}</div>
                <div className="text-sm text-gray-600">Nivel Rey</div>
              </div>
              <div className="text-center p-4 bg-green-50 rounded-lg">
                <Heart className="w-8 h-8 mx-auto mb-2 text-green-600" />
                <div className="text-lg font-bold">{playerStats.donations}</div>
                <div className="text-sm text-gray-600">Donaciones</div>
              </div>
              <div className="text-center p-4 bg-purple-50 rounded-lg">
                <Target className="w-8 h-8 mx-auto mb-2 text-purple-600" />
                <div className="text-lg font-bold">{playerStats.wins}</div>
                <div className="text-sm text-gray-600">Victorias</div>
              </div>
            </div>

            <div>
              <h4 className="font-medium mb-3">Progreso de Temporada</h4>
              <div className="space-y-3">
                <div className="flex justify-between items-center">
                  <span>Cofres Abiertos</span>
                  <span className="font-medium">124/200</span>
                </div>
                <div className="w-full bg-gray-200 rounded-full h-2">
                  <div className="bg-purple-500 h-2 rounded-full" style={{ width: '62%' }}></div>
                </div>
                
                <div className="flex justify-between items-center">
                  <span>Coronas Obtenidas</span>
                  <span className="font-medium">86/100</span>
                </div>
                <div className="w-full bg-gray-200 rounded-full h-2">
                  <div className="bg-yellow-500 h-2 rounded-full" style={{ width: '86%' }}></div>
                </div>
              </div>
            </div>

            <div>
              <h4 className="font-medium mb-3">Logros Recientes</h4>
              <div className="space-y-2">
                {['Destructor de Torres', '100 Victorias', 'Donador Generoso'].map((achievement, i) => (
                  <div key={i} className="flex items-center gap-3 p-2 bg-gray-50 rounded-lg">
                    <div className="w-8 h-8 bg-gold-400 rounded-full flex items-center justify-center">
                      <Star className="w-4 h-4 text-yellow-600" />
                    </div>
                    <span className="font-medium">{achievement}</span>
                  </div>
                ))}
              </div>
            </div>
          </div>
        </CardContent>
      </Card>
    </div>
  );

  const renderTabContent = () => {
    switch (activeTab) {
      case 'deck-builder':
        return renderDeckBuilder();
      case 'upgrade-calc':
        return renderUpgradeCalculator();
      case 'battle-tracker':
        return renderBattleTracker();
      case 'meta-analysis':
        return renderMetaAnalysis();
      case 'clan-tools':
        return renderClanTools();
      case 'profile':
        return renderProfile();
      default:
        return renderDeckBuilder();
    }
  };

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 via-purple-50 to-pink-50">
      <div className="container mx-auto px-4 py-6">
        {/* Header */}
        <div className="text-center mb-8">
          <h1 className="text-4xl font-bold bg-gradient-to-r from-purple-600 to-blue-600 bg-clip-text text-transparent mb-2">
            Clash Royale Companion
          </h1>
          <p className="text-gray-600">Tu herramienta definitiva para dominar las arenas</p>
        </div>

        {/* Navigation Tabs */}
        <div className="flex flex-wrap justify-center gap-2 mb-8">
          {tabs.map((tab) => {
            const IconComponent = tab.icon;
            return (
              <button
                key={tab.id}
                onClick={() => setActiveTab(tab.id)}
                className={`flex items-center gap-2 px-4 py-2 rounded-lg font-medium transition-all ${
                  activeTab === tab.id
                    ? 'bg-purple-500 text-white shadow-lg'
                    : 'bg-white text-gray-700 hover:bg-purple-50 hover:text-purple-600'
                }`}
              >
                <IconComponent className="w-4 h-4" />
                <span className="hidden sm:inline">{tab.name}</span>
              </button>
            );
          })}
        </div>

        {/* Quick Stats Bar */}
        <div className="grid grid-cols-2 md:grid-cols-5 gap-4 mb-8">
          <div className="bg-white p-4 rounded-xl shadow-md text-center">
            <Trophy className="w-6 h-6 mx-auto mb-2 text-yellow-500" />
            <div className="text-lg font-bold text-yellow-600">{playerStats.trophies}</div>
            <div className="text-xs text-gray-600">Trofeos</div>
          </div>
          <div className="bg-white p-4 rounded-xl shadow-md text-center">
            <Crown className="w-6 h-6 mx-auto mb-2 text-purple-500" />
            <div className="text-lg font-bold text-purple-600">{playerStats.level}</div>
            <div className="text-xs text-gray-600">Nivel</div>
          </div>
          <div className="bg-white p-4 rounded-xl shadow-md text-center">
            <Target className="w-6 h-6 mx-auto mb-2 text-green-500" />
            <div className="text-lg font-bold text-green-600">{playerStats.wins}</div>
            <div className="text-xs text-gray-600">Victorias</div>
          </div>
          <div className="bg-white p-4 rounded-xl shadow-md text-center">
            <Heart className="w-6 h-6 mx-auto mb-2 text-red-500" />
            <div className="text-lg font-bold text-red-600">{playerStats.donations}</div>
            <div className="text-xs text-gray-600">Donaciones</div>
          </div>
          <div className="bg-white p-4 rounded-xl shadow-md text-center">
            <BarChart3 className="w-6 h-6 mx-auto mb-2 text-blue-500" />
            <div className="text-lg font-bold text-blue-600">
              {(playerStats.wins / (playerStats.wins + playerStats.losses) * 100).toFixed(1)}%
            </div>
            <div className="text-xs text-gray-600">Win Rate</div>
          </div>
        </div>

        {/* Tab Content */}
        <div className="max-w-7xl mx-auto">
          {renderTabContent()}
        </div>

        {/* Additional Features Section */}
        {activeTab === 'deck-builder' && (
          <div className="mt-8 grid grid-cols-1 md:grid-cols-3 gap-6">
            <Card>
              <CardHeader>
                <CardTitle className="text-lg">Consejos de Deck</CardTitle>
              </CardHeader>
              <CardContent>
                <div className="space-y-3">
                  <div className="flex items-start gap-2">
                    <Zap className="w-4 h-4 text-yellow-500 mt-1 flex-shrink-0" />
                    <p className="text-sm">Mantén el costo promedio entre 3.0 - 4.0</p>
                  </div>
                  <div className="flex items-start gap-2">
                    <Shield className="w-4 h-4 text-blue-500 mt-1 flex-shrink-0" />
                    <p className="text-sm">Incluye al menos una carta defensiva</p>
                  </div>
                  <div className="flex items-start gap-2">
                    <Sword className="w-4 h-4 text-red-500 mt-1 flex-shrink-0" />
                    <p className="text-sm">Asegúrate de tener una condición de victoria clara</p>
                  </div>
                </div>
              </CardContent>
            </Card>

            <Card>
              <CardHeader>
                <CardTitle className="text-lg">Synergias Populares</CardTitle>
              </CardHeader>
              <CardContent>
                <div className="space-y-2">
                  <div className="p-2 bg-purple-50 rounded">
                    <div className="font-medium text-sm">Hog + Fireball</div>
                    <div className="text-xs text-gray-600">Combo clásico de daño</div>
                  </div>
                  <div className="p-2 bg-blue-50 rounded">
                    <div className="font-medium text-sm">Giant + Wizard</div>
                    <div className="text-xs text-gray-600">Tanque + apoyo</div>
                  </div>
                  <div className="p-2 bg-green-50 rounded">
                    <div className="font-medium text-sm">Knight + Archers</div>
                    <div className="text-xs text-gray-600">Defensa económica</div>
                  </div>
                </div>
              </CardContent>
            </Card>

            <Card>
              <CardHeader>
                <CardTitle className="text-lg">Meta Actual</CardTitle>
              </CardHeader>
              <CardContent>
                <div className="space-y-2">
                  <div className="flex justify-between items-center">
                    <span className="text-sm">Hog Cycle</span>
                    <span className="text-xs bg-green-100 text-green-800 px-2 py-1 rounded">S Tier</span>
                  </div>
                  <div className="flex justify-between items-center">
                    <span className="text-sm">Giant Beatdown</span>
                    <span className="text-xs bg-blue-100 text-blue-800 px-2 py-1 rounded">A Tier</span>
                  </div>
                  <div className="flex justify-between items-center">
                    <span className="text-sm">Miner Control</span>
                    <span className="text-xs bg-yellow-100 text-yellow-800 px-2 py-1 rounded">B Tier</span>
                  </div>
                </div>
              </CardContent>
            </Card>
          </div>
        )}

        {/* Footer */}
        <div className="text-center mt-12 pt-8 border-t border-gray-200">
          <div className="flex justify-center items-center gap-4 mb-4">
            <button className="flex items-center gap-2 px-4 py-2 bg-blue-500 text-white rounded-lg hover:bg-blue-600">
              <Download className="w-4 h-4" />
              Exportar Datos
            </button>
            <button className="flex items-center gap-2 px-4 py-2 bg-green-500 text-white rounded-lg hover:bg-green-600">
              <Upload className="w-4 h-4" />
              Importar Datos
            </button>
            <button className="flex items-center gap-2 px-4 py-2 bg-gray-500 text-white rounded-lg hover:bg-gray-600">
              <Settings className="w-4 h-4" />
              Configuración
            </button>
          </div>
          <p className="text-sm text-gray-500">
            Clash Royale Companion - Creado para la comunidad de jugadores
          </p>
        </div>
      </div>
    </div>
  );
};

export default ClashRoyaleCompanion;