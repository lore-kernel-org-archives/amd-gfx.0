Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FDF606A6B3
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 13:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ViMz75/5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C54D310F361;
	Mon,  7 Dec 2026 13:39:57 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012027.outbound.protection.outlook.com [52.101.53.27])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 727E810EA1A
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 13:39:51 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G6jyxmXqqFNvCjFPtHiZMZN9lDUJoRemlAWKEM5JU12LpAuGYD9lxEaFmdi3saPuRm9DXzTZgwJQqIp2p/3pSqxz/uBY9+NwJq7wNHhPknuRIMQtvHlLeyDUUTIwftN7Zvhsi2CeydgSSTCqSy3kxsj3b17yAbKZudLxLe1Goggfj4BBpvWqo+sJ+rriMG45v3EfAjUFOtFH3CVl+OJkyl21HXVS7r9iNJaL6g4UHSmTVdkIG1FBsRHoyMdgpcmimYtzDaZPCRUzXjLg88opt/bXLuO+KeH/imEjEd17L5s66SS3TUxHfiVRk48r4U1bTjgWvx7QUp+j4m2Yb9hXIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ApXZz6IOFZKEpCikzffpvGztAnfx5W4crbpISDzDPlk=;
 b=cR1LEjIUskZ5DYhZTsZZR7gqfY0KaTzj2lMQ1a9yxEgnPqnrEctE3w8Jg8Hn9JM+HF8hob5ag5fK2QQz8EBFC0Www9VbRcIw1yFxsSL/JycOgVLOunzBdAHX2SNia37bw5NMrmPXG1uOh80kPoqTYNarmvUeqrQKBOINGFV2SxbKVJ2+6ps1rY2N9aeoEU00bA8wn7GAw1YmxovkzKCd4XqegBoxp2yQhWcJx4N+q1omYAgAron3KBpU2OuiANGu03NsB3Wd1T7k/XvQvFJyX1ur9/UaOh6E8eHNY12KUif1Cgr0E5IIcXvBPP1cb6gp312zx/7eeyxV/eh4kBHu3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ApXZz6IOFZKEpCikzffpvGztAnfx5W4crbpISDzDPlk=;
 b=ViMz75/56dxMh79YKVuEMXIEaz2DOWsVYVXd/xAXkibkCSDnycIl23saiMldlTKv26AUxrAuGFO6jT5iJgnDNogTzm5SaKLglkpk63iOC7KZlAHn626FVQEbBnFRZv/5aN9B0/KtxoWjmjqgRZv8R9Snma4vIt7Hx+8yjYi5+m4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by CH3PR12MB9027.namprd12.prod.outlook.com (2603:10b6:610:120::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:39:44 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:39:44 +0000
Message-ID: <196a8e3f-bd40-44f5-acac-fe8b346b9e05@amd.com>
Date: Mon, 7 Dec 2026 19:09:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/pm: Use min/2 as deep sleep threshold
From: "Lazar, Lijo" <lijo.lazar@amd.com>
To: amd-gfx@lists.freedesktop.org
Cc: Hawking.Zhang@amd.com, Alexander.Deucher@amd.com, Asad.Kamal@amd.com,
 kevinyang.wang@amd.com
References: <20261123041850.2586764-1-lijo.lazar@amd.com>
 <a5e7f3df-7a50-468b-95a5-35fa675139ee@amd.com>
Content-Language: en-US
In-Reply-To: <a5e7f3df-7a50-468b-95a5-35fa675139ee@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0170.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::7) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|CH3PR12MB9027:EE_
X-MS-Office365-Filtering-Correlation-Id: 73de90a0-7262-406e-62a2-08df54678d4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|6133799003|22082099003|18002099003|56012099006|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: slE5/QC+ITXr3yCTfMCGkMQRwMPqM1swaK2LSPvgOAKraBHOynHSTtOQkJLIEoW2otGJJ+XrF3PMHkqzTPf1RhRBtNCpw82dpZmDrv+tMqN8SvnCmNYc2X0yEq/Y5v7/nu477YAFBSfnVtdOQWtnrB6DL05IvJQmDBJdHKljgmmRnEuJ9WK+gF+uhFE/+6UhpR7IhGJUtG8Jh7+/qtwVbXgLaIQ/KStk4+rtv1Lp/kMlCO1Rcm1b+pigKRraWDhsCzKqQT0saUWCRpRCXD4IaBlzId3whcIyIQJbm3aoHyPjVDuEPQlGh3F2niuVxw+ZkVH1RUSlGQw4BblbvqRJr9JNChBZ3wWmILNEHMcFrf7f5pPG9uxVc2wC7uzlCpBhlN1cZ562vUA/oyokmDY7WSvdbFmp+R8lex1hyTapv4zMZZw4siEnS/y2w8S2eG2weVHQDSnFbH7Egpqmm/L0EQxmuHkxH1gUVDTIxb100XQxdjZXQdTA4Huwf7uH8hqq6z3GTyetG4Knd9nonAv32yRlV9ZTY+f2ZKE6fEiTDw9426eWfBeha3R6X/Is5WrBrfUXn+X2Hyvir9fHLP+79xLIAhEkQhNdjXLoYv3+DsqUpkCq0TLvv33kKIHspTtZi+qeEQNGcLYdrrGQlGng+Gl21oPRpuiinHcBt1utHx0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(56012099006)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZmxNMXVORDJZeHBPbXJtSHo5ZEdYSzFLcUhPMG5HQTZCL0lkSkVZWGp5L042?=
 =?utf-8?B?N1liS0w1eGJlc0lqNUdtZFlicHlGUkMyZVE2SnZWeGY3Z1hGdGhYM1FOSFhk?=
 =?utf-8?B?MldXTW1qOXhuczBWNllEQzdZZXc0anFrKzk3UEUrdHZxVjM5aGNNLzNyNWRh?=
 =?utf-8?B?QnFGYS84Z0p6b3JRWllNT29KQWlSQTRNcVpsZUZ3UDNYUFIvaUtScjBGR210?=
 =?utf-8?B?OEN0RFRDT29EcEE1TzdYZUQ3WE9MUWpNa3JZQU93dUNDNVRRc0FXaXhQS0xH?=
 =?utf-8?B?T25RQ0l0S0g3UVVqTHR2ZGNHbHdIK05RcHlabEg0Z0tJRm5Ha1cwR1c0NUhv?=
 =?utf-8?B?YXRkd05iR1FvaDZsRUFsOEZiWjljcUlSUmJNOGlCa1NnVHdSUmdVTmhrUzla?=
 =?utf-8?B?Ukg3UXVxNEJ3bTI1NVA4a0o0MkhobVZoQ0laYjloZndUcFNVOHk5VkFNc1RW?=
 =?utf-8?B?a3hKQXFLTFVnZy9GNjc1TFFML1hLZ21MZ0k2RTdicmZHSjZOK1VnUExCQmt5?=
 =?utf-8?B?T3JJTFIwMkZOZ2ZodTM3NVZhbEVhck1DalNUUnk3WFNIQ09tTlljMzRDRWQ2?=
 =?utf-8?B?a0JoZnJ3eUkrNm8yQXJOLzZ3V2E0aDJhSVJ1anVpRVVOaGFmWVRMT1Nob3BX?=
 =?utf-8?B?YzRBcXV2cVNxYVdDR1pGeC80YzhtTFRielF2aTY5dlhvbjVlYTl6bkcrY1F4?=
 =?utf-8?B?V0JCbjBkWm9xVkY3UkxveG1EejZ4dll5ck12c3hrbitKek1tWjRIRUlaM3lk?=
 =?utf-8?B?aldZWXlZYlQ5M1JEL3FMZjJYeW1mbXhSTG1ZYXlmTUVJbzhWeWpFZmRFVzdG?=
 =?utf-8?B?eFJ2c0d3dGVKemxDTzJqK0UvM2Jzd1dKM3VGYWE1UkhVMXdFM2ZPd25uUXBv?=
 =?utf-8?B?QjUrSk1LQWdVenpzQmNsRlZFamxYQ0dVK0M1WkVLQ1dzWXFtZ09SV09QZTJ4?=
 =?utf-8?B?TGIrNHYrdmNOSkc1akJtL0xtekNVYzJTQ0hubWNiRmE0N001akpqNXQ4cmpl?=
 =?utf-8?B?Qk5DaDlqVGhwMzZDQXAvWlU0dlpmV2tIY2VuNkEzTnhjZEZYcCtHSnhpQjAw?=
 =?utf-8?B?enFDVFgyVXRFSGt3a0FPZnR2MEErS1A0VWoySkZqd3l1Kzl1YXpDbmxuWUt1?=
 =?utf-8?B?QWR1VFEyVHRhM2tnbXFuYWNCalYyVHRpNlEyNG5RN1RRVkpMV1gxSmptcGZY?=
 =?utf-8?B?Uk56SFpXRGZzcDFiUmNLTnN4Y2ozWGFna25SMHVxUWgxYk9wUkJqeE5mN2la?=
 =?utf-8?B?Q3owSVVaUStCMDlNK2NpTzVkTmpxZ1N3NlN4V0w0allTWjJXUDYxUm9BUXIw?=
 =?utf-8?B?MjBOUlZhbi9kRmRMSHUvd05NOFlqUi9ubmFsYkJ4K1FnV1FwZlhXcndad2V2?=
 =?utf-8?B?djJkRVUvRHdxbzNwc1ZFdUJBcXY4Y1AydW5peGtnK012ZWFZQTZOeTBvMW0r?=
 =?utf-8?B?S3Fnc0hTbDZETW1MQU5QREVMQ0c5dWJYWnBwMHJxUVRPYmNHbUVIYVR2eWJJ?=
 =?utf-8?B?WkNsZmlNNGNXd2RZamVRZHQ3WEFCSm15S0VLTmQ1Y3hXVThpSG1KWktIdUQr?=
 =?utf-8?B?OE92NVFpOXV4Z0NKd0hiZ1BCMWl3K2NZenNDODVWd0VHb1FlbkVHV3lvdzYv?=
 =?utf-8?B?VWxnQWo5V0djSGlQVW1jd25qbTdLdXZGc0pyZjc5d0hUYmtwN3EzYVU0NG1r?=
 =?utf-8?B?RmFqaVg3NFIzdmF1Q2Fwc2RjOWJST2dNVjZQaEFJVmc4KzBFZkxpYVhXTk9x?=
 =?utf-8?B?d3JJQ0dNMU9xTEV1QndQT3NHUS9TY1pFaWJMejloRlR1aDJ2enFPb0d4Umdo?=
 =?utf-8?B?NjZpV2V6Ym13T3lMbWZDNjI4THpYK2hJVjNRKytvOHBqdyswQXVjRDBNOVhJ?=
 =?utf-8?B?bkVLd01lSHNXY09YLzlyY1NEOGYxNUVNSFNIeDJDcjloaUJOVVdINE9ONzFw?=
 =?utf-8?B?aEZRVEJuQUU0WFc5K2NlendmR0cvOG55eWJCQ2RXaytBdHhVTytTY2FTZGxP?=
 =?utf-8?B?N1BwV0FzM3pQS3cyUU5hcWdwYmtGS0dsdE5rWDRPV1ArN09pK0kyNGdSMjdU?=
 =?utf-8?B?WE9oeWtFaXltSTRwc0hqblREcEZPVlRPQVlINUxtWWtqNFBETzFONllzbVUx?=
 =?utf-8?B?anByQ01GTGNHR3l2UFFaWkVhbllkTGlncE94ZnlTc05Mb2xDYkJSdGhoeUdT?=
 =?utf-8?B?WUZTa1ZzTUUxM3RRQkx2dmxkdXg3bEZVMFdFKzZqZjBIa3MyZmE1T1lldWwz?=
 =?utf-8?B?Wlo5L3Mxb1phNzhZZFNNNlg0dVYxN3Rjc2hIaHBVSjVRU2dONGh1S1dWLzRD?=
 =?utf-8?Q?Rp88TiWKPQlaaIUgSO?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73de90a0-7262-406e-62a2-08df54678d4c
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:39:44.0508 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1Z8d4b3AKEucZeUu5LY0A9YdTiISLc4CS+OhSIm6eWZtP/gR7w+Mja/2ex4JvZcy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9027
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

<ping>

On 26-Nov-26 10:31 AM, Lazar, Lijo wrote:
> <ping>
> 
> On 23-Nov-26 9:48 AM, Lijo Lazar wrote:
>> Deep sleep clock levels are lower than min clock/2. Report as deep sleep
>> level only if current clock is lower than half of min clock.
>>
>> Show current, min, max in ascending order for fine grained clock.
>>
>> Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
>> ---
>>   drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c | 26 ++++++++++++++++++++------
>>   1 file changed, 20 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c b/drivers/gpu/drm/ 
>> amd/pm/swsmu/smu_cmn.c
>> index 4b31c99ab7e9..b83ee7cf56e3 100644
>> --- a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
>> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
>> @@ -1428,8 +1428,8 @@ int smu_cmn_print_dpm_clk_levels(struct 
>> smu_context *smu,
>>       min_clk = SMU_DPM_TABLE_MIN(dpm_table);
>>       max_clk = SMU_DPM_TABLE_MAX(dpm_table);
>> -    /* A clock below DPM0 is reported as a special deep-sleep level. */
>> -    is_deep_sleep = cur_clk < min_clk;
>> +    /* Deep sleep threshold is half of the min clock */
>> +    is_deep_sleep = cur_clk < min_clk / 2;
>>       if (is_deep_sleep) {
>>           size += sysfs_emit_at(buf, size, "S: %uMhz *\n", cur_clk);
>>           level_index = 1;
>> @@ -1475,11 +1475,25 @@ int smu_cmn_print_dpm_clk_levels(struct 
>> smu_context *smu,
>>               } else if (smu_cmn_freqs_match(cur_clk, max_clk)) {
>>                   lvl = 1;
>>               } else {
>> -                /* NOTE: use index '1' to show current clock value */
>> -                lvl = 1;
>>                   count = 3;
>> -                freq_values[1] = cur_clk;
>> -                freq_values[2] = max_clk;
>> +                /*
>> +                 * Current clock may lie outside [min, max].
>> +                 * Print values in ascending order.
>> +                 */
>> +                if (cur_clk < min_clk) {
>> +                    freq_values[0] = cur_clk;
>> +                    freq_values[1] = min_clk;
>> +                    freq_values[2] = max_clk;
>> +                    lvl = 0;
>> +                } else if (cur_clk > max_clk) {
>> +                    freq_values[2] = cur_clk;
>> +                    lvl = 2;
>> +                } else {
>> +                    freq_values[0] = min_clk;
>> +                    freq_values[1] = cur_clk;
>> +                    freq_values[2] = max_clk;
>> +                    lvl = 1;
>> +                }
>>               }
>>           }
> 

