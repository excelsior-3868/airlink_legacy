{include file="sections/header.tpl"}

<div class="dashboard-container">
    <div class="header">
        <div class="panel-heading" style="font-size: 20px">
            Billings
        </div>
        <div class="balance">Balance : <strong>{$w['available_balance']} /-</strong></div>   </div>

    <div class="chart-section">
        <h2>Monthly Recharge Graph</h2>
        <p>Year {$chart_year}</p>
        <canvas id="rechargeChart"></canvas>
    </div>

    <div class="action-panels">
        <div class="panel recharge">
            <h3><i class="icon-refresh"></i> Recharge</h3>
            <div class="customer-search-container" style="position: relative;">
                <input type="text" id="customer_search" class="form-control dropdown_user" placeholder="Type at least 3 letters to search users">
                <div id="customer_dropdown" style="display: none; position: absolute; width: 100%; max-height: 200px; overflow-y: auto; background-color: white; border: 1px solid #ced6e0; border-radius: 0 0 8px 8px; z-index: 100; box-shadow: 0 4px 8px rgba(0,0,0,0.1);">
                    {foreach $tc as $c}
                        <div class="customer-item" style="padding: 10px; cursor: pointer; border-bottom: 1px solid #f1f2f6;"
                             onclick="selectCustomer('{$c.id}', '{$c.username}')">
                            {$c.username} - {$c.fullname}
                        </div>
                    {/foreach}
                </div>
            </div>
            <input type="hidden" id="selected_customer_id">
            <button class="btn primary" id="recharge_btn" disabled onclick="rechargeCustomer()">
                <i class="icon-reload"></i> Recharge
            </button>
        </div>
        <div class="panel account">
            <h3><i class="icon-wallet"></i> Account</h3>
            <button class="btn secondary">
                <i class="icon-calendar"></i> Extend Date
            </button>
            <button class="btn secondary">
                <i class="icon-exchange"></i> Fund Transfer
            </button>
        </div>

        <div class="panel report">
            <h3><i class="icon-report"></i> Report</h3>
            <button class="btn accent" onclick="redirectToUser()">
                <i class="icon-list"></i> User Wise
            </button>
            <button class="btn accent" onclick="redirectToPeriod()">
                <i class="icon-list"></i> Date Wise
            </button>
        </div>
    </div>
</div>

<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>
    .dashboard-container {
        font-family: 'Segoe UI', sans-serif;
        padding: 0 20px;
        background: #fff;
        color: #333;
        max-width: 1200px;
        margin: auto;
    }
    a{
        text-decoration: none;
        color: white;
    }

    .header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        font-size: 18px;
    }
    .balance {
        font-size: 16px;
        color: #1e272e;
        background: #dfe6e9;
        padding: 8px 14px;
        border-radius: 10px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
    }
    .chart-section {
        background: linear-gradient(to right, #00c6ff, #0072ff);
        padding: 100px;
        border-radius: 15px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        margin: 20px 30px;
        text-align: center;
        color: #fff;
    }
    #rechargeChart {
        width: 100%;
        max-width: 100%;
        height: 70px;
        display: block;
        margin: 0 auto;
    }
    .action-panels {
        display: flex;
        flex-wrap: wrap;
        justify-content: space-between;
        gap: 20px;
    }
    .panel {
        background: #ffffff;
        padding: 20px;
        border-radius: 15px;
        flex: 1;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        display: flex;
        flex-direction: column;
        gap: 14px;
        min-width: 280px;
    }
    .panel h3 {
        margin-bottom: 10px;
        font-size: 18px;
        color: #2d3436;
    }
    .dropdown_user {
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ced6e0;
        font-size: 16px;
        background-color: #f1f2f6;
    }
    .btn {
        padding: 12px;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
        font-weight: 600;
        display: flex;
        align-items: center;
        gap: 10px;
        justify-content: center;
    }
    .btn.primary {
        background-color: #1e90ff;
        color: white;
    }
    .btn.primary:hover {
        background-color: #3742fa;
        transform: scale(1.05);
    }
    .btn.secondary {
        background-color: #00b894;
        color: white;
    }
    .btn.secondary:hover {
        background-color: #00cec9;
        transform: scale(1.05);
    }
    .btn.accent {
        background-color: #ff6b81;
        color: white;
    }
    .btn.accent:hover {
        background-color: #ff4757;
        transform: scale(1.05);
    }
</style>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>
    function redirectToPeriod() {
        window.location.href = "{$_url}reports/by-period";
    }
    function redirectToUser() {
        window.location.href = "{$_url}reports/by-user";
    }
    const ctx = document.getElementById('rechargeChart').getContext('2d');
    const rechargeChart = new Chart(ctx, {
        type: 'line',
        data: {
            labels: ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'],
            datasets: [{
                label: 'Amount',
                data: [240000, 400000, 470000, 350000, 0, 0, 0, 0, 0, 0, 0, 0],
                borderColor: '#ffffff',
                backgroundColor: 'rgba(255, 255, 255, 0.2)',
                tension: 0.4,
                fill: true,
                pointBackgroundColor: '#fff',
                pointBorderColor: '#fff',
                pointRadius: 5,
                pointHoverRadius: 7,
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: true, position: 'right', labels: { color: '#fff' } },
            },
            scales: {
                y: {
                    beginAtZero: true,
                    ticks: {
                        callback: value => value / 1000 + 'k',
                        color: '#fff'
                    },
                    grid: { color: 'rgba(255,255,255,0.2)' }
                },
                x: {
                    ticks: { color: '#fff' },
                    grid: { color: 'rgba(255,255,255,0.1)' }
                }
            }
        }
    });
</script>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const searchInput = document.getElementById('customer_search');
        const dropdown = document.getElementById('customer_dropdown');
        const items = dropdown.querySelectorAll('.customer-item');

        // Show/hide dropdown based on input
        searchInput.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();

            if (searchTerm.length < 3) {
                dropdown.style.display = 'none';
                return;
            }

            let anyVisible = false;

            items.forEach(function(item) {
                const text = item.textContent.toLowerCase();
                if (text.includes(searchTerm)) {
                    item.style.display = 'block';
                    anyVisible = true;
                } else {
                    item.style.display = 'none';
                }
            });

            dropdown.style.display = anyVisible ? 'block' : 'none';
        });

        // Hide dropdown when clicking outside
        document.addEventListener('click', function(e) {
            if (e.target !== searchInput) {
                dropdown.style.display = 'none';
            }
        });

        // Show dropdown when clicking on input
        searchInput.addEventListener('click', function() {
            const searchTerm = this.value.toLowerCase();
            if (searchTerm.length >= 3) {
                dropdown.style.display = 'block';
            }
        });
    });

    // Select customer function
    function selectCustomer(id, username) {
        document.getElementById('customer_search').value = username;
        document.getElementById('selected_customer_id').value = id;
        document.getElementById('customer_dropdown').style.display = 'none';
        document.getElementById('recharge_btn').disabled = false;
    }

    // Recharge button click handler
    function rechargeCustomer() {
        const customerId = document.getElementById('selected_customer_id').value;
        if (customerId) {
            // Create form for submission
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '{$_url}customers/manage-pppoe';

            // Create hidden input for customer ID
            const idInput = document.createElement('input');
            idInput.type = 'hidden';
            idInput.name = 'delete_id[]';
            idInput.value = customerId;

            // Create hidden input for action
            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'myBut';
            actionInput.value = 'recharge';

            // Add inputs to form
            form.appendChild(idInput);
            form.appendChild(actionInput);

            // Add form to document and submit
            document.body.appendChild(form);
            form.submit();
        }
    }
</script>

{include file="sections/footer.tpl"}