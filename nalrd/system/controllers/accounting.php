<?php

/**
 * PHP Mikrotik Billing (https://ibnux.github.io/phpmixbill/)
 * @copyright	Copyright (C) 2014-2015 PHP Mikrotik Billing
 * @license		GNU General Public License version 2 or later; see LICENSE.txt
 **/
_admin();
$ui->assign('_title', $_L['Accounting'] . ' - ' . $config['CompanyName']);
$ui->assign('_system_menu', 'accounting');

$action = $routes['1'];
$admin = Admin::_info();
$ui->assign('_admin', $admin);

use PEAR2\Net\RouterOS;

require_once 'system/autoload/PEAR2/Autoload.php';

if ($admin['user_type'] != 'Admin' and $admin['user_type'] != 'Sales' and $admin['user_type'] != 'Regular' and $admin['user_type'] != 'POS') {
    r2(U . "dashboard", 'e', $_L['Do_Not_Access']);
}

switch ($action) {

    case 'journal':

        $ui->display('journal.tpl');

        break;

    case 'ppoe_users':
        if ($admin['user_type'] == 'Admin' || $admin['user_type'] == 'Sales') {
            $ui->assign('xfooter', '<script type="text/javascript" src="ui/lib/c/customers.js"></script>');
            $username = _post('username');
            if ($username != '') {
                $paginator = Paginator::bootstrap('tbl_customers', 'username', '%' . $username . '%');
                $d = ORM::for_table('tbl_customers')
                    ->where('type', 'pppoe')
                    ->where_like('username', '%' . $username . '%')
                    ->offset($paginator['startpoint'])
                    ->limit($paginator['limit'])
                    ->order_by_desc('id')
                    ->find_many();
            } else {
                $paginator = Paginator::bootstrap('tbl_customers');
                $d = ORM::for_table('tbl_customers')->raw_query("
						SELECT * FROM tbl_customers
						WHERE type = 'PPPOE'
						GROUP BY id, username, fullname, address, phonenumber
						ORDER BY id DESC LIMIT 10
					")->find_many();
            }
            $ui->assign('d', $d);
            $ui->display('ppoe-users.tpl');
        } else {
            $POS = $_SESSION['adname']; // Ensure variable is $POS (uppercase) to match query
            $ui->assign('xfooter', '<script type="text/javascript" src="ui/lib/c/customers.js"></script>');
            $username = _post('username');
            if ($username != '') {
                $paginator = Paginator::bootstrap('tbl_customers', 'username', '%' . $username . '%');
                $d = ORM::for_table('tbl_customers')
                    ->where('type', 'pppoe')
                    ->where('generated_by', $POS)
                    ->where_like('username', '%' . $username . '%')
                    ->offset($paginator['startpoint'])
                    ->limit($paginator['limit'])
                    ->order_by_desc('id')
                    ->find_many();
            } else {
                $paginator = Paginator::bootstrap('tbl_customers');
                $d = ORM::for_table('tbl_customers')->raw_query("
						SELECT * FROM tbl_customers
						WHERE type = 'pppoe' AND generated_by = '$POS'
						ORDER BY id DESC LIMIT 10
					")->find_many();
            }
            $ui->assign('d', $d);
            $ui->assign('paginator', $paginator);
            $ui->display('ppoe-users.tpl');
        }
        break;

    default:
        echo 'action not defined';
}