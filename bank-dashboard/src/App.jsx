import React from 'react';
import Dashboard from './components/Dashboard';
import accounts from './data/accounts.json';
import metrics from './data/metrics.json';

function App() {
  return (
    <Dashboard accounts={accounts} metrics={metrics} />
  );
}

export default App;
