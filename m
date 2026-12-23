Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540AD606A339
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 14:06:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=4NAeO/mM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE38510E1C0;
	Wed, 23 Dec 2026 14:06:27 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012002.outbound.protection.outlook.com
 [40.93.195.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D18010E1C0
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 14:06:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h2ZQOgJdDoVf1TgByA5B0qoJh5MrT1wdPZ+nIKk9wrRJ3f1Lk0KNSxyVpI/ZQV1ihucAofCBdkqL/j1G6YHvnTkWgJCprRxGCSF57SZxYrrcA6i8ZrKKHoAD6g6pkn0LR8G4lFriPb3bOXoIBJMJ6NkIUtHCUdyfk/ziOzt+q3B8fKzKquuv01as0dK7wMI72oBQSKg781rulJhGrphNtyZ1GH9NtWfj64TozIDSIh93BOqVt32re1zBvgI4ywoYpgDOHOhgcWtd8FoJregzSUeZrw8BzLf5B87r/4vqxbDlly2Y5MJSSqW6kM3AZP0c9k+x321gprVmygt3myF7Kw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vuquDl0Y/G6BliwkPM0MgAF13sNW2Lu+DLT1MtzFoFE=;
 b=c+kd9QPBF8qb2qF+wJIegPRYZGVJ8R/DtPnCPfYElpMhLWjQSn042LpTZPRQeAQvieO7FXaT62XHcguejgDApVtTzjuzs4HbPSL+cjBr6D5z5YTZpESZjB7Nh7g8VYvKN6jR0KW1bXEkgdgIT9BVxI9c9Ial8ZgizmRP+BKaILUI7REjR6+OII8IjCSU0nVjfHJ4VKWqxHH0AyoeKT32FZNf5/h71W6sFtTk6hoxl5Nq3mEoibUONVZY//pUyUsjAji+WEl1jvY1wE/YAlg93b1HliO7q2NIj4OCkiM6DcAXXI6KzEXykf3EIYxb59DfeyzvMQva7IBanYUK8X8/Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vuquDl0Y/G6BliwkPM0MgAF13sNW2Lu+DLT1MtzFoFE=;
 b=4NAeO/mMHfSlfGD1mwJ0x6xoQI5lZ+ss1aOiqN6dYM1sV68KQBmKBXPwI4DtlByOmOE4hyUzVxY3XAArnWBb92hW1b97W76XBpNE9jWYP2mWDrydmAkn2r4dJ1kyIn6lwJwBshLvf6375D7cKQ8JHZgm2UlExKb7TdPUUyX4RRo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by BN5PR12MB9510.namprd12.prod.outlook.com (2603:10b6:408:2ac::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 23 Dec
 2026 14:06:19 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%2]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 14:06:17 +0000
Message-ID: <45e352c8-0296-429d-8363-6cded10fbd03@amd.com>
Date: Wed, 23 Dec 2026 19:36:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/1] drm/amd/pm: report FCLK levels on SMU v13.0.5
To: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>,
 amd-gfx@lists.freedesktop.org, Alexander.Deucher@amd.com,
 Kevin.Wang@amd.com, Christian.Koenig@amd.com
Cc: Priya.Hosur@amd.com, Pratik.Vishwakarma@amd.com,
 Veerabadhran.Gopalakrishnan@amd.com
References: <cover.1797413007.git.Satyanarayana.Yandapalli@amd.com>
 <37396f8f8f7c60600ade30a58067fd05d6ff1119.1797413007.git.Satyanarayana.Yandapalli@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <37396f8f8f7c60600ade30a58067fd05d6ff1119.1797413007.git.Satyanarayana.Yandapalli@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0026.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::7) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|BN5PR12MB9510:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c40ad97-b341-4b18-6722-08df60fde963
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261009223027099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261021121427099003|4143699003|56012099006|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: coZa1H22gdswQjAJpREDQw1Gnwv90DCBasRz9Zxfxf9rKfxPbMmvmIKRy6EiJTlCeNqY1sn9wkjO8oFdbTFrqD77t1/S96s9JBd0SrdzCE0tzMovNH5s97GfYrnrZOKhLw3oq4bdkk5sPkhUDuIT7BnUxN3xMLIk6W6Pd6zw9bUvQ2UGG7RchLfX9yIqXCqkwZRSkgnAjwaGUp4snnyPg+wwuEMvYgR96OiVblqN0MytB1d8iOPSXFo5d1jeJJc88Avi9BN+vIxcKtavWqFajZG/DbFdKigHilX4dtQWj3bfKB/3lEXxghQqlmtZe/QtBHBsCXlzS/LdlpbzOVdDhN16hMMYw0xQJqRCtqDTpDtFndRPvBPE24jhYwKNUitGj5R5cNE2vWDSU1ltuPPVBqNBnBqYvwafSGVesAjIWrGPIL3YELgEyGelvG6/HEX/6n6wWnxcye6R069oU9txlOjNt34BCESADHLDvakS0oaoXiVe5bL0axEymCZbb1GTu0boyut0GbCOK4dPWNavSu/t1ZDCeeR1tjTuoxJ5s+rMyKDZvBgboZ1Gl3TnEsRXc+Paw2G6PCkEHWgg27onDCFRyHZnQvxdrIpKAKZgsVzlPQ1jC9WxfSXRsYnf0yFJV/xHUfxZLpME6HzVloN0n816ZnXqFfTiyIDbebrwfcA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261021121427099003)(4143699003)(56012099006)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wm05WmFuUGhXRW9wNTI1MHl2bS85MzgzK090UkR4NjhPeUFKUVNmUzFVZnNi?=
 =?utf-8?B?T21mMFRabDFIWXJabTBmVjc2ais4Witxb1lqcW55dFg2WXphYjdTcGVFNUxN?=
 =?utf-8?B?NDI4ZGpWR1FPeGEyamVHZThmeWs4eEVaNVJIVkFUWXpERTZYUDRkd21admls?=
 =?utf-8?B?b1BXK01RQXJ0bjFYUE1GLytZYUkzYUgzdjUwZGdnU0UrMklqYzZRSnErdkY5?=
 =?utf-8?B?Um94VzVSM2JpZG45K0VHZWQ3clBTUUJOa2R3cEpoUGJUcmxPRFJwaWdXRmhV?=
 =?utf-8?B?cDU4YVNRK2t1M29LRUhyQzFTREVWR2JWZWlucDlUN2JBc1R0ZTVvYWZVcmdE?=
 =?utf-8?B?VlI4WUVOOXZHdVEzR09hRUpDS1FCTnpwSVVYM0RyMjFjaDAxY3BJRWhJUy8y?=
 =?utf-8?B?SVg1c2o3dFB0a0hpRjIrUzlNS2gvcjY3RGZwWFN6RnhSSHY5bFFqVzVsbXhT?=
 =?utf-8?B?bEg3NFA4bWdSTE5DckdabGFIcjBram1IWHdyTnJDaEh6ZTh0YUdPVHZkdXZD?=
 =?utf-8?B?Ri9MN0JLakVsV014d1ptZTBKV0JmUlU2M29oYUdFeitnNUVwMjc2NnFFMk1M?=
 =?utf-8?B?c3FnM1QvQjFLUnRGR21MbFppSnhSdSt5UkZsczZKVmlra2plOFlFZUZpZkUx?=
 =?utf-8?B?VDRlMHpoQW1ZWFVTdmNFVUFCM2RwVERxcVo4UUkySlNUdUZQN3c4ak80SFVB?=
 =?utf-8?B?SitnSUVQNHpUc1M1eW1abXhpL2U3K2hKRE9SS0p6TERsR2Y1T1JmWHVoZHRm?=
 =?utf-8?B?V1BRaFloNUlwWFVMUVQ5eURRWXp1cmFsWkRzemN1eXJPeGJvTUZrdGdGcWt6?=
 =?utf-8?B?QkQ0UzFKUUd1WkpWN2l2VkdTdUlwR2lhaWFncGtJNml1c2txeHhWWFFyMTc5?=
 =?utf-8?B?UDRaUW1mQ2hBa1FZK0Y4dTJiRU1LZFhsKzFjbjVyVGM1cXBnZkNiMTc2VHBB?=
 =?utf-8?B?UFJqOExWVUdlWUFXQk1sbC9XSG84dnFuZXNMaEJFcjNrN1ZQSW9HdEtrTWov?=
 =?utf-8?B?NzF3aG96QUVqOFNPRnQ0RmVsTUt0SUZmbndCM3lyNklSMmpGUkRIaUNhR2kw?=
 =?utf-8?B?ZHJwYURyZ05MZkpNanpIVkUrc2h4TXdRQmNoVHdBWFJ5NVhjMTlqSE9KTERv?=
 =?utf-8?B?NVplNWRscmJqV01JSmpadHJSVXlwRThLcVlJZnlMVXkyY1pTUkZSczVOSWtC?=
 =?utf-8?B?czNZN0NiTGFEUnB0czhZNktKczZheThGMUJubmN0UzB3NWVEN1pyTFVJZE5x?=
 =?utf-8?B?TVhxVWM2L0p5TjdBV1JTdGFhbkFuNTNOeXFZMi9jRGtKNTlBd0FlemIwU0JD?=
 =?utf-8?B?eTJSQXJwSFBTL3hidHhVVGgrZDBMNEhBQnZvUWNNM0NXUWZhMmlyWHJybW1w?=
 =?utf-8?B?TGlPUlVrMlVEZ2Fxalk1Y2tVQnhnT0RuMTU0MmpGV0R4R3NmTmxYa1ZUSWRI?=
 =?utf-8?B?OUhaSWZ0bWM4T05mMHE0dmt6UHllelFSbkhrSUhiN2Y4elZ4dVZuS2o4RWxC?=
 =?utf-8?B?SHlkVU1Xa082a05EbnNtcWdCOGloSTRaSCtYaWF0MHI5WVJrYzJMb05aa0Vl?=
 =?utf-8?B?TEZqZ2MrRzNoWjlJSkFYZjUvME9vVHJNUFR4eG1wd2pqdDRBclV6OU83Vk1H?=
 =?utf-8?B?VnlJbFEvRGh6ZWRjUXpQenpmZjJ3clpoV0RITTEyazJqUWZaQXlsVnpES0J5?=
 =?utf-8?B?QWh2N01NeTdEMlVoRGZoejVwV2ZydzRjckdrbE9nYS9VZ3RuOFEvSVFNZG5B?=
 =?utf-8?B?YXQ3Vnk0emNBRmZ0dlFTeThIMnJ3YTJUczZhQ3E1dHFKMngxV3lxaW04Y1Z6?=
 =?utf-8?B?L3kzbHRYLzRpSktuNUxmdXViYXdLbUk1clM0NDgyZDE1Ni96UDkvSWQrVE9P?=
 =?utf-8?B?b2RpNmphLzhTQS9tVkdEQ3hHRk12dXNkTVVtRDdSK0MyOFJTVDBRUU0yV0xI?=
 =?utf-8?B?TlI3RGJ0OEtOSDU2N0hZZ2sybFYxK2VVZktQOVNRQ3VXc1MzcFhvcDBnb1pM?=
 =?utf-8?B?R3k1UlV0c3YrV3k1aUNzc0xLbFdLMHdsYVMwUWE5cFN5RHJmV3dDamZzSkps?=
 =?utf-8?B?QW5XZlpjZ2FZK0QzOE9RSFNpSGp2a0pibWpNcHpDTWM2QUx0dnIwclhzVTN0?=
 =?utf-8?B?ZytwbzdXeHRZdy9oR2thRFp0a3pnYWVQV1NFbXdZMURlSHU1ZzRKZ05lVm9u?=
 =?utf-8?B?N3hGaUpLR3BYVzFvMnQvTGtKVVNyZGFoZHlGSUprNFZDd090NjhFdHdqTDZz?=
 =?utf-8?B?TVlKbWtXMUJaZkJHME1NSkN5OWR1U05tUnVGM2tlMEMzUlo4WUxickFIdEdK?=
 =?utf-8?Q?Gbx1u581HS6ytMhaeA?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c40ad97-b341-4b18-6722-08df60fde963
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 14:06:17.1024 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Fo6NrTJpbgdoYD06AaZnSbGhPxMuUDF6J5mXiqVhh0XdPT4u7TZw4UZqdrcJkotn
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9510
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 16-Dec-26 3:09 PM, Satyanarayana Yandapalli wrote:
> Reading pp_dpm_fclk on SMU v13.0.5 currently returns an empty result.
> Although SmuMetrics does not provide the current FCLK, the DF P-state
> table contains paired MEMCLK and FCLK values.
> 
> Report the FCLK levels from the DF P-state table and infer the current
> FCLK by matching the current MEMCLK against the table. If there is no
> match, report the levels without marking an active one.
> 
> Signed-off-by: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
> ---
>   .../drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c  | 32 +++++++++++++++++++
>   1 file changed, 32 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> index f95b15af436d..2d951ac028bf 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> @@ -871,6 +871,8 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
>   	int i, idx, size = *offset, ret = 0, start_offset = *offset;
>   	uint32_t cur_value = 0, value = 0, count = 0;
>   	uint32_t min = 0, max = 0;
> +	int current_pstate = -1;
> +	uint32_t mclk;
>   
>   	switch (clk_type) {
>   	case SMU_OD_SCLK:
> @@ -928,6 +930,36 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
>   		size += sysfs_emit_at(buf, size, "2: %uMhz %s\n", max,
>   				i == 2 ? "*" : "");
>   		break;
> +	case SMU_FCLK:
> +		ret = smu_v13_0_5_get_current_clk_freq(smu, SMU_MCLK, &cur_value);
> +		if (ret)
> +			return ret;
> +
> +		ret = smu_v13_0_5_get_dpm_level_count(smu, SMU_FCLK, &count);
> +		if (ret)
> +			return ret;
> +
> +		for (i = 0; i < count; i++) {
> +			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_MCLK, i, &mclk);
> +			if (ret)
> +				return ret;
> +			if (mclk == cur_value) {
> +				current_pstate = i;
> +				break;
> +			}
> +		}
> +
> +		for (i = 0; i < count; i++) {
> +			idx = count - i - 1;


I think you need to keep the MCLK matching loop also inside this one. In 
case two P-states have the same MCLK, it's considered running at a 
higher P-state with this logic. MCLK print logic is different.

To match, better bring the mclk fetch inside this loop. Then use the 
same check as MCLK for printing the current level of FCLK.

(mclk_at_this_index == current_mclk)

Thanks,
Lijo

> +			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_FCLK, idx, &value);
> +			if (ret)
> +				return ret;
> +
> +			size += sysfs_emit_at(buf, size, "%d: %uMhz %s\n",
> +					i, value,
> +					idx == current_pstate ? "*" : "");
> +		}
> +		break;
>   	default:
>   		break;
>   	}

