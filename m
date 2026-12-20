Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FB3606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 15:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=zu7IL//K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2956310E030;
	Sun, 20 Dec 2026 15:17:51 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010049.outbound.protection.outlook.com [52.101.46.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4258710E030
 for <amd-gfx@lists.freedesktop.org>; Sun, 20 Dec 2026 15:17:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xAHQg/H7ieB1+ZWvTpffcyncAaqWQhg7uYcvpODV7xSvpoV1dWFfc1JoqJ/QkrWUsBgXP8f95xUAibd3O2jfqPncK03xeU146lxljYr/p9qbqiRNHBmdsfFnRKx7brpzcq8OONUv81II6/iRQkIQbvBB7cN0k5H4+alz1pRXYy1S8GM9w9/1/qQnwGlUrRdP7VZd9G9dU+G+QxzD2V8yZxjpMCa/mrHZjOj8ZIRlhnqki/LV+jlo2aZ5NOyhCDleQ3KRjB1u5qjCr/dNgOULuXJOZ6SrW6NJVfevsMCOZK7trxejof1pecgwgX8NSVpnUSbN/bos8QVHMoAZ5Q7eJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NicaF6cOAP5f7O72swBZGyZsibAmxVcQ139IDSn2kSs=;
 b=Fhm071sUM8X+2ogAT3zFI9XwxafrKbSmAXLwo8i8cveNqndCJEKUrELLXKOTm3ExTNvoGaq7esr+qApjtzCOFdQu9dNssVe1cayD0Hxy0pUQ2J7JGhhj7rIe1cUnaybVe9AQt7ukUmez25L/r1rzT/n0DupNYFLPqPUOJGV9L+4nt/EAc075QZ2BcICev5+oQAp+Dslk4xylM7bMUIHh7HxGNJzv7lNWmGhAILe88WmCEl4JBgCFSpc1obEDCTwsUwjh0KudKN2slub5zQ7/Tw0NrWWpc36YNYhTN8Bbds/xMrK7L4eSCamO7gaX6InkQIuiUS9Zc9CAlkCI7VA8Fw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NicaF6cOAP5f7O72swBZGyZsibAmxVcQ139IDSn2kSs=;
 b=zu7IL//K8x+Ibv7l+F7LWvNUixVqQGBLsOG7bMCbgUVEhS2WE0mbThVwRB6NZz9iK7xwLFkHfR5Jhk3UvWUyETV2Sdx/Ao3MF1q/MqlRWWdmu1QMx668awGkc1a/0Lxt4Fe81RjakojuEVCaHnxXjs7Qpx6modsOmanD/LyQzS4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 PH7PR12MB7965.namprd12.prod.outlook.com (2603:10b6:510:270::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Sun, 20 Dec 2026 15:17:40 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0731.011; Sun, 20 Dec 2026
 15:17:40 +0000
Message-ID: <81d4a63f-b96e-44e9-8560-f58c9f73cd83@amd.com>
Date: Sun, 20 Dec 2026 09:17:38 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] cpufreq/amd-pstate: Add EPP tuning value for 0x1a/0xdc
Content-Language: en-US
To: Vishal Badole <Vishal.Badole@amd.com>, Alexander.Deucher@amd.com,
 amd-gfx@lists.freedesktop.org, Jagadish.Hadimani@amd.com,
 Rajesh1.Kumar@amd.com
Cc: Kanala.RamalingeswaraReddy@amd.com, Veerabadhran.Gopalakrishnan@amd.com
References: <20261218090023.496632-1-Vishal.Badole@amd.com>
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261218090023.496632-1-Vishal.Badole@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SN6P244CA0027.NAMP244.PROD.OUTLOOK.COM
 (2603:10b6:805:106::36) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|PH7PR12MB7965:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ce88f8e-bc06-4230-64b2-08df5eac6363
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|261009221227099003|18002099003|22082099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: e/2rr0A+zrYKf7pIylTWpZcWDcjFDa7yw8FUu5vX1ZJ14feVNAIwtf9Es7L/Rz6gEe6kD2z/ENMik3vdKEKuBXp/ltP1xqz5RQF3GRsAppWxD0fvMf2T7GPoklrYR4lxKgjylmjllbU2KskNsihZqDr1TtoO5OzHS5yliSlfF8CZhDze9N34ZdNMMafRqWRunk7VdbmQ06QsL9Eg5NlPW28rtsrUowSxgiJTnOHLGbwcXg/agJU8r3NJmM1RXJxQmTUckZgwhrdPfdOtYGkAP9WOHOinvsjDj05bqQEx81IIRKTkkrRcUP/AB8F69JrDO7X3Yps/PspuYGFbZFWyQkbcESN5DyBI5id34P4chCakg1yvq+V6P/lfy9f8pjMB3l1s+U2y46RReGvE7Avc0hPcOpF/kIOiUN3oWy5+2kNYILR7OMQrDjO/kgsvk1SUU5Fs2kdIsa09mku1FkTlxAkk+o6obilT8JBCr/MOmhGu8VDiIxuka/mcAfRRHQNoEF0dSy9je2kn+ByPN5IcqzlCDPBOuFPikDdJUf/5ucXMfh07tHq8TebbCi1DoS3h3bqOdgRCeDhnPomcdfDCZ9oK8V4Nm0ilk1RwI8fjlbhGhS+KJuFbPahi4Aak8hjH
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB5867.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?alFwUHRpelJkNFFMSmVJQk1jb2tKT0grK2pnbE1qNHkvY1Y2T0V2WEpWWmd4?=
 =?utf-8?B?NEpiNklpaGNKVEVtclh0T3oreFp1cHNtbDhvdTBjalVNVVIzeFBSOGZuOFJD?=
 =?utf-8?B?ellZQ1liY1ZwRk5HSGVtR3VCSDVoVm80bFA1OVcwUTU4RXJIZnptbTNReVZy?=
 =?utf-8?B?cmxzOUd4UDhQNmY5UUdVRWR3Q3ZCcFltak5xWTBrd1kyZVA2V0c5dDBsUnVX?=
 =?utf-8?B?RDdWbUJVSEZlQTJZbk1lTndvcXpVZy9XcHp4L1l6M2oxVGJvS3Z6SGtyWnFK?=
 =?utf-8?B?Zk5ZbWdqbUNxUkRRbitZNmlnMGdtV09hUG9aZHBxK0JQeE8vWFNOUDYya0ZB?=
 =?utf-8?B?NkQxNy9mTUFOQkdQZU1iN250bjF4NENEbFZReWYzM1RkaG1HbzhlNStyQXgw?=
 =?utf-8?B?bzN2QWFsUDQ4dWtVZkkvS0ZqRXpBeUF2U3B1UGoxa0ptbmRMcFh2VDRMcXJJ?=
 =?utf-8?B?aVdibS9rajJYaHVSWVhUWlR3MFkwenlVZFo5bmw2c2I2MDAwc0VLWVJyaFVa?=
 =?utf-8?B?NEtTWFBJV1Z6aG4zdm01S2Q0QlQ5bzY0SnliWEJndU1kZDlEdGdENHVFVWxM?=
 =?utf-8?B?a0cyZURlU2NzZloxRkZpTUNLci9xckNpZ3hCWVBJc3NqRlVhUmFVdXNIb1V2?=
 =?utf-8?B?dHBWdmZXaGFNaFZ0RWdzL085Mys2QXhoM0M0eXUzMW9wSjgxbEJub1dON3A0?=
 =?utf-8?B?d3FSU3NNQ0RCNHhXaGY3TTJzZXc0YkFyWU1WSElBUGY3alJZT3BNOXVXSVZK?=
 =?utf-8?B?bFBGNy9WcFRZZE5aZWJUMWtUVU1BSVJCQnVkK2VUa1Facy9KaFRvRlhYelE4?=
 =?utf-8?B?c0ljckZKc0JOVUdwT1hhYzZYd2N2TUc5SzRTdGFxSC9YWFBwNThqZ1FJL09h?=
 =?utf-8?B?MXp1b0RVQTFheUdJNmc3RUQrSVRLSEdkRzZ0Vkk3MlJzWUZCODNDUXBpNkVT?=
 =?utf-8?B?WTFONmF2NDJHczA0QVhsV3crZERDTUZMQy9DL3E2OTIxeU9vRFdHR2NIYVg4?=
 =?utf-8?B?cXpFS0kwakVKTm9mNnA1WVp3aitwN0JkYk8vaTRJaXYwUHYxcEU2UjF4dUxI?=
 =?utf-8?B?WEx4ZnZlOUx1bjRiOW5rcUdZR2FaUDZPdHFsUFNHWVdRSGpzZW0wdkQ3bTJi?=
 =?utf-8?B?ZGNEWWtLOHR2TVZ3NGxEdkUrS3ZtWFlsMkVZcUQwenhiNlM0cWFKQllKM1k1?=
 =?utf-8?B?UGhzd0RtQkhlTUwxblN2c1R1SlAvazl4cEVSTEJ4SjJZOGlKV0N5VFNxVURR?=
 =?utf-8?B?T0djTzArMXoxVkZFU1lDR2xvVFUvQ0ovaTBwUnlFQ214dFQ1d2JMQjVSMEZa?=
 =?utf-8?B?a3J5RjdQcU5ZemNXMEdRVm04K2c1YVhQNmpDd1A5cmREeGpJWTZUQy9Xa2Jr?=
 =?utf-8?B?V0dUbUxMalIwZGs0RGEwRGhxc0ZJcC9haW9NaDV0WmEySTlFbE5xZFlxWmdu?=
 =?utf-8?B?VzJuV2UwRzI0TWNENm5UNmRBQ3ZOalB3ayswWld3Z001RGR4b2hMcDZycUw0?=
 =?utf-8?B?WDVLMXNoRGtuMW9NUnF1WWovNnZURDBEMGZmUUU1d0Fra1hpQnkyZDJnTCtT?=
 =?utf-8?B?cjNDMnFTRDBqVzM0VU8rbkZ2WDVkRHp3MnZYYysvYThOSDlOOFEyWUd5U0pj?=
 =?utf-8?B?Y2FkMmN3aXhqeEp4L0lKYWhjWlQ1R3dzU01FYzRGMnJvYjJHdkJxQ25oa0d1?=
 =?utf-8?B?MUx2cnVWT2VyWTVjSFduRmJ3MGJsbmNmaldFUXBFalNVUUFNcjR4VmF1Y09t?=
 =?utf-8?B?cUdTQTM5L01iM1cyS3JxMUE1V0xoWno1MXJkbU9ia1FYM3RRdWxjN2JnUEZB?=
 =?utf-8?B?QWZUSkM0dmZDYnZwZG5jUXFGSWhmQzl2ZTlpeGQ5Tm9SMFdBWU9pa083OUpH?=
 =?utf-8?B?NjZDak9DZ3RhcXRjVTFEc1Zhb2FNSHNLZkF3LzlDbVhlZWh3eEdsa0FXZFBy?=
 =?utf-8?B?THpLUTZEU3ZqdENYMXhXWURqd3phWHRVcndMYUs5d3JFTWZjWVNyZ2Rtd0N3?=
 =?utf-8?B?VVRrc3lnVzNMSDNPUXZUSmp3U1UyenUrUklVQmk2U3B3RythaW9wZDlMTVp0?=
 =?utf-8?B?OFpYcnh2bUxlZmdIbmhmTFlYdjhqekl0LzRXS0ZsejlXa01GdDR0Q2N4cndS?=
 =?utf-8?B?VmUwQ2l5cE1IN2FNOUtZR0psK0lLdVQrRWgwN0FscGxIMjh5NHZweUlSQ2Js?=
 =?utf-8?B?a1dNdmdNazNWcW5DZUJsb1p0bjMzREpOZm91WC96bDFqVFZzclprbnltdFVP?=
 =?utf-8?B?UnRNUVgwUGMvbE1rWHE1cHNmK0RaYmEvbDNFdlRLT1VRMnJrYW1oYzgwTG5l?=
 =?utf-8?Q?27po+AL5SB22sUh3or?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ce88f8e-bc06-4230-64b2-08df5eac6363
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 20 Dec 2026 15:17:40.5842 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BQ/EC81+3K1RImXskLbYtcbOuBgLBLb6n9XeZf7IJGjTIZd8pqIPH4ut8wdDnUqcFgwqKuT68Dsb30p35e2nGg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB7965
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/18/26 03:00, Vishal Badole wrote:
> SoC 0x1A/0xDC needs different tuning values than other Zen 6 SoC.
> 
> Signed-off-by: Vishal Badole <Vishal.Badole@amd.com>
> ---
>   drivers/cpufreq/amd-pstate.c | 16 ++++++++++++++++
>   1 file changed, 16 insertions(+)
> 

FYI, this was a duplicate submission sent to the incorrect mailling list 
as it merges through linux-pm.  I've merged in the submission to 
linux-pm [1] through amd-pstate git [2]

Link: 
https://lore.kernel.org/linux-pm/20261219033537.2821602-1-Vishal.Badole@amd.com/ 
[1]
Link: 
https://git.kernel.org/pub/scm/linux/kernel/git/superm1/linux.git/commit/?h=bleeding-edge&id=ba1330c0ae5ab70baf73584b039f2a67e941a668 
[2]

> diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
> index 230eeb44958c..acc8419c641c 100644
> --- a/drivers/cpufreq/amd-pstate.c
> +++ b/drivers/cpufreq/amd-pstate.c
> @@ -227,11 +227,27 @@ static const struct amd_pstate_epp_soc epp_soc_zen6_client __initconst = {
>   	},
>   };
>   
> +static const struct amd_pstate_epp_soc epp_soc_zen6_dc __initconst = {
> +	.efficiency_core  = {
> +				.performance = 64,
> +				.balance_performance = 64,
> +				.balance_power = 64,
> +				.power = 115
> +	},
> +	.low_power_core  = {
> +				.performance = 64,
> +				.balance_performance = 64,
> +				.balance_power = 115,
> +				.power = 115,
> +	},
> +};
> +
>   static const struct x86_cpu_id amd_pstate_epp_soc_ids[] __initconst = {
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x80, &epp_soc_zen6_client),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x81, &epp_soc_zen6_client),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x84, &epp_soc_zen6_client),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0x85, &epp_soc_zen6_client),
> +	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xdc, &epp_soc_zen6_dc),
>   	X86_MATCH_VENDOR_FAM_MODEL(AMD, 0x1A, 0xe0, &epp_soc_zen6_client),
>   	{}
>   };

