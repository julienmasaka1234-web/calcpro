// features/electrical/data/models/electrical_formulas_data.dart
import '../../domain/entities/electrical_formula.dart';

class ElectricalFormulasData {
  static List<ElectricalFormula> getAllFormulas() {
    return [
      // Ohm's Law
      ElectricalFormula(
        id: 'ohms_law',
        name: "Loi d'Ohm / Ohm's Law",
        category: 'Électricité Générale / General Electricity',
        description: 'Relation between voltage, current, and resistance',
        formula: 'V = R × I',
        latexFormula: r'V = R \times I',
        variables: const [
          FormulaVariable(
            symbol: 'V',
            name: 'Voltage',
            unit: 'V',
            description: 'Potential difference',
          ),
          FormulaVariable(
            symbol: 'R',
            name: 'Resistance',
            unit: 'Ω',
            description: 'Electrical resistance',
          ),
          FormulaVariable(
            symbol: 'I',
            name: 'Current',
            unit: 'A',
            description: 'Electric current',
          ),
        ],
        notes: 'Fundamental law of electricity discovered by Georg Ohm in 1827.',
      ),

      // Electrical Power
      ElectricalFormula(
        id: 'power',
        name: 'Puissance Électrique / Electrical Power',
        category: 'Électricité Générale / General Electricity',
        description: 'Electrical power calculations',
        formula: 'P = V × I = R × I² = V²/R',
        latexFormula: r'P = V \times I = R \times I^2 = \frac{V^2}{R}',
        variables: const [
          FormulaVariable(
            symbol: 'P',
            name: 'Power',
            unit: 'W',
            description: 'Electrical power',
          ),
          FormulaVariable(
            symbol: 'V',
            name: 'Voltage',
            unit: 'V',
            description: 'Potential difference',
          ),
          FormulaVariable(
            symbol: 'I',
            name: 'Current',
            unit: 'A',
            description: 'Electric current',
          ),
          FormulaVariable(
            symbol: 'R',
            name: 'Resistance',
            unit: 'Ω',
            description: 'Electrical resistance',
          ),
        ],
        notes: 'Power is the rate of energy transfer per unit time.',
      ),

      // Voltage Divider
      ElectricalFormula(
        id: 'voltage_divider',
        name: 'Diviseur de Tension / Voltage Divider',
        category: 'Électricité Générale / General Electricity',
        description: 'Output voltage in a voltage divider circuit',
        formula: 'Vout = Vin × (R2 / (R1 + R2))',
        latexFormula: r'V_{out} = V_{in} \times \frac{R_2}{R_1 + R_2}',
        variables: const [
          FormulaVariable(
            symbol: 'Vout',
            name: 'Output Voltage',
            unit: 'V',
            description: 'Voltage across R2',
          ),
          FormulaVariable(
            symbol: 'Vin',
            name: 'Input Voltage',
            unit: 'V',
            description: 'Source voltage',
          ),
          FormulaVariable(
            symbol: 'R1',
            name: 'Resistance 1',
            unit: 'Ω',
            description: 'First resistor',
          ),
          FormulaVariable(
            symbol: 'R2',
            name: 'Resistance 2',
            unit: 'Ω',
            description: 'Second resistor',
          ),
        ],
        notes: 'Used to create a lower voltage from a higher voltage source.',
      ),

      // RC Circuit
      ElectricalFormula(
        id: 'rc_circuit',
        name: 'Circuit RC / RC Circuit',
        category: 'Électronique / Electronics',
        description: 'Time constant and charging/discharging',
        formula: 'τ = R × C',
        latexFormula: r'\tau = R \times C',
        variables: const [
          FormulaVariable(
            symbol: 'τ',
            name: 'Time Constant',
            unit: 's',
            description: 'Time to reach 63.2% of final value',
          ),
          FormulaVariable(
            symbol: 'R',
            name: 'Resistance',
            unit: 'Ω',
            description: 'Circuit resistance',
          ),
          FormulaVariable(
            symbol: 'C',
            name: 'Capacitance',
            unit: 'F',
            description: 'Circuit capacitance',
          ),
        ],
        notes: 'Voltage: V(t) = V₀(1 - e^(-t/τ)) for charging\n'
            'V(t) = V₀e^(-t/τ) for discharging',
      ),

      // Transformer
      ElectricalFormula(
        id: 'transformer',
        name: 'Transformateur / Transformer',
        category: 'Machines / Machines',
        description: 'Voltage and current transformation ratio',
        formula: 'V1/V2 = N1/N2 = I2/I1',
        latexFormula: r'\frac{V_1}{V_2} = \frac{N_1}{N_2} = \frac{I_2}{I_1}',
        variables: const [
          FormulaVariable(
            symbol: 'V1',
            name: 'Primary Voltage',
            unit: 'V',
            description: 'Input voltage',
          ),
          FormulaVariable(
            symbol: 'V2',
            name: 'Secondary Voltage',
            unit: 'V',
            description: 'Output voltage',
          ),
          FormulaVariable(
            symbol: 'N1',
            name: 'Primary Turns',
            unit: 'turns',
            description: 'Number of primary coil turns',
          ),
          FormulaVariable(
            symbol: 'N2',
            name: 'Secondary Turns',
            unit: 'turns',
            description: 'Number of secondary coil turns',
          ),
          FormulaVariable(
            symbol: 'I1',
            name: 'Primary Current',
            unit: 'A',
            description: 'Input current',
          ),
          FormulaVariable(
            symbol: 'I2',
            name: 'Secondary Current',
            unit: 'A',
            description: 'Output current',
          ),
        ],
        notes: 'Assumes ideal transformer with no losses.',
      ),

      // Series Resistors
      ElectricalFormula(
        id: 'series_resistors',
        name: 'Résistances en Série / Series Resistors',
        category: 'Électricité Générale / General Electricity',
        description: 'Total resistance of resistors in series',
        formula: 'Rtotal = R1 + R2 + R3 + ...',
        latexFormula: r'R_{total} = R_1 + R_2 + R_3 + ...',
        variables: const [
          FormulaVariable(
            symbol: 'Rtotal',
            name: 'Total Resistance',
            unit: 'Ω',
            description: 'Equivalent resistance',
          ),
        ],
        notes: 'Current is the same through all resistors in series.',
      ),

      // Parallel Resistors
      ElectricalFormula(
        id: 'parallel_resistors',
        name: 'Résistances en Parallèle / Parallel Resistors',
        category: 'Électricité Générale / General Electricity',
        description: 'Total resistance of resistors in parallel',
        formula: '1/Rtotal = 1/R1 + 1/R2 + 1/R3 + ...',
        latexFormula: r'\frac{1}{R_{total}} = \frac{1}{R_1} + \frac{1}{R_2} + \frac{1}{R_3} + ...',
        variables: const [
          FormulaVariable(
            symbol: 'Rtotal',
            name: 'Total Resistance',
            unit: 'Ω',
            description: 'Equivalent resistance',
          ),
        ],
        notes: 'Voltage is the same across all resistors in parallel.',
      ),

      // Capacitor Energy
      ElectricalFormula(
        id: 'capacitor_energy',
        name: 'Énergie du Condensateur / Capacitor Energy',
        category: 'Électronique / Electronics',
        description: 'Energy stored in a capacitor',
        formula: 'E = ½CV²',
        latexFormula: r'E = \frac{1}{2}CV^2',
        variables: const [
          FormulaVariable(
            symbol: 'E',
            name: 'Energy',
            unit: 'J',
            description: 'Stored energy',
          ),
          FormulaVariable(
            symbol: 'C',
            name: 'Capacitance',
            unit: 'F',
            description: 'Capacitor capacitance',
          ),
          FormulaVariable(
            symbol: 'V',
            name: 'Voltage',
            unit: 'V',
            description: 'Voltage across capacitor',
          ),
        ],
      ),

      // Inductor Energy
      ElectricalFormula(
        id: 'inductor_energy',
        name: 'Énergie de la Bobine / Inductor Energy',
        category: 'Électronique / Electronics',
        description: 'Energy stored in an inductor',
        formula: 'E = ½LI²',
        latexFormula: r'E = \frac{1}{2}LI^2',
        variables: const [
          FormulaVariable(
            symbol: 'E',
            name: 'Energy',
            unit: 'J',
            description: 'Stored energy',
          ),
          FormulaVariable(
            symbol: 'L',
            name: 'Inductance',
            unit: 'H',
            description: 'Inductor inductance',
          ),
          FormulaVariable(
            symbol: 'I',
            name: 'Current',
            unit: 'A',
            description: 'Current through inductor',
          ),
        ],
      ),
    ];
  }

  static List<String> getCategories() {
    return [
      'Électricité Générale / General Electricity',
      'Électronique / Electronics',
      'Machines / Machines',
      'Automation',
    ];
  }

  static List<ElectricalFormula> getFormulasByCategory(String category) {
    return getAllFormulas()
        .where((formula) => formula.category == category)
        .toList();
  }
}