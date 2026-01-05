import React from 'react';
import StatusCard from './StatusCard';
import MetricsChart from './MetricsChart';
import AccountList from './AccountList';

const Dashboard = ({ accounts, metrics }) => {
  return (
    <div className="min-h-screen bg-gray-50">
      <div className="bg-bank-primary shadow-md">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="py-6">
            <h1 className="text-3xl font-bold text-white">Bank Account Dashboard</h1>
            <p className="mt-2 text-bank-accent">Monitor and manage bank accounts</p>
          </div>
        </div>
      </div>
      
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        <StatusCard accounts={accounts} />
        
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
          <div className="lg:col-span-2">
            <MetricsChart metrics={metrics} />
          </div>
        </div>
        
        <AccountList accounts={accounts} />
      </div>
    </div>
  );
};

export default Dashboard;
