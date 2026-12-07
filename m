Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A8D606A332
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 13:43:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rQBRLeUd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E9AF510E3F0;
	Mon,  7 Dec 2026 13:43:26 +0000 (UTC)
Received: from PH8PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11012035.outbound.protection.outlook.com [40.107.209.35])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFC3B10E3F0
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 13:43:20 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=flf7X0yP8EkTe6MGZlXFW+d7dn2fpbOJ+MLTkRpT36cneeHc3OUwfmdmnxoWApAJAI+1tOHcjgebePyuHZvu5ObehUl54hgaECkx3OvE2aT08VGHZ612Oa97CZrVc/4eqbBTdNBcYJmedWwNzt5tDmuGBIAbjPwymnvzXzygu7yhzmXOIhlwVD/M2sPnGT27F7MMyBE3X/HgrUn4G0gdFUowvVrb6BFgEvqwe8+b/fwEKL69tfvsORtVA85tRjugj4jtGLhmUCa9i1hLKL+RGiyA8VmQPQO309mrzAAtcpv+5IG3wOq7jVeY6fSGLTVC/imjDUPJBoZ46GaFfRE7Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9BoY/mVeS+6QLOJ193eoJ/eIfd0rJQElvndcgx6xzBE=;
 b=g7RqHX8Msji655butJctnjDG8nDTGfPS3vPrWzqPYcWHUERWBT+fLoRx1bK097U5fajy0OAXebCucDOSPJzBFCbgfRl3Fb++yNnToZPBi1kZIDJKJxHZDpo+alE6joQuWzf0TqOLDD18nQ6nxvw/umxYHAqG6Dn32geodBOltfp45O37XcikpGm3QN6yY1PynT4+jtC9XRYw0r+/VLWUk72GUPa6tM+d4DR7cgMmU87gnjAA8klmUi3br15kbVWRF8uBWy2Cm1L2JXJpV+enwZUdpVXvYo1521BcJiaWyRfutbCkZzWtZW8Mtt7M2MeetS7hba43BxqB7HDPu8YdUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9BoY/mVeS+6QLOJ193eoJ/eIfd0rJQElvndcgx6xzBE=;
 b=rQBRLeUdlMAyucliOddIugO3qlepGEkMr9p5gq2aaYGcFzu6yVtfJOuTahc1ymptc3OA0Gq9XD0xwVdbhLUZ/LxENXq+rG8vH/MJ+qF6Ee6v2kbx6b2MaffuMhUN/Z4Zuw42pg5+LqWtMyvsxqHHgeYzXeS5k/D03QIGqH8cSBM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by CY8PR12MB8337.namprd12.prod.outlook.com (2603:10b6:930:7d::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:43:18 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:43:18 +0000
Message-ID: <994a37ba-6af9-4a67-a438-4edd4369a152@amd.com>
Date: Mon, 7 Dec 2026 19:13:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/1] drm/amd/pm: report FCLK levels on SMU v13.0.5
To: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>,
 amd-gfx@lists.freedesktop.org, Alexander.Deucher@amd.com,
 Kevin.Wang@amd.com, Christian.Koenig@amd.com
Cc: Priya.Hosur@amd.com, Pratik.Vishwakarma@amd.com,
 Veerabadhran.Gopalakrishnan@amd.com
References: <cover.1796639944.git.Satyanarayana.Yandapalli@amd.com>
 <f4f97906ae530cb06e1ddd229a503cc380361d38.1796639944.git.Satyanarayana.Yandapalli@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <f4f97906ae530cb06e1ddd229a503cc380361d38.1796639944.git.Satyanarayana.Yandapalli@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0172.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::16) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|CY8PR12MB8337:EE_
X-MS-Office365-Filtering-Correlation-Id: 1bb731ee-ab1f-4ad2-24ac-08df54680ce9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|5023799004|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6Kg39zGxGXyqkh1ZlfT8ntlw65Cq6vhhzxhETeMjGrxb+vs7ZqcTxxww2+1G1ebSZ/IUvB4qffAf/OfK5vuRMp8arwo20c/eu9yOFM5XvL7l2JR/GYajtH8YxlrVVW5LbfcnOofYX0vM8h0c2XWL4Tcvv1quzGgo2DNykpGxR+lNufN4NqON75m5KkXhKX+mJtLj7QEzMaZ6Eor+8sgLFXpssLEf6AgmU4ZUZLVgfhsPemsNVfenH56JHDtvditY4eoczQTSmyBQ7GILMwXhHU18lQ/khdhAJaEXs4ghgXjSCR6Jr6AxMcLnjO16MKCK1IIqfMuDrnYNM5YrAck61xfPkfuvVvohc1V8C2I3oEl7/yE4merR/6dy1VIDDYvUrU7iTnN5Bs9AhS1BYfc589vEnQ/8yuIipA3m9xS2aUD9/4UMsL9/Ba7YwQX9iW3v73s4VAwViENpCeclzmPo/VCGRd5rHPWs8VgUAHRnN5pSdWOw1c3cv/Y3vnN+K0XrUGUgSTO/8iVJ+Q+3mxyGIlp9zIam3D5zZ/NZVnAIk+jOxWbn4C9A43hc+dq0pOjcDN/oCq0SdiY+rXgsmqtWkV5rVJPDYO0X8AI+4oXfmRlsIhYyfzQU2qKnP/7zHfSfmLmqsb8/FDhYGtlK+eAFIFaGunnBgHczf8vPu6E5Q64=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?azNIVnhnaVROSEd6cER2ekRPNGJRWEZQQm9HdWNrN3lFZ0pNb0lwSGpPSUZK?=
 =?utf-8?B?djNxNm5LL3hrWkIzeDlEQkZZcXJ1SXNEVjNsaThHc2lkdzZPMG16akNwa3Zq?=
 =?utf-8?B?MlgwTDFBREF0N2cweHN2SS9mMk94YytxWlpIVXRuMXVMZUZZSnBhM2J3ZXhB?=
 =?utf-8?B?b2FHMHZnb0habktmSkJGTnNXbjdSWGZqUlhBeXhZbm5DcmdzQmVxb1E5WmJl?=
 =?utf-8?B?QlJVRTZURHYvdTNqVlp1cFdQUXpuRStVdFpHM09idVVjRWh0UnhET2VUb2x1?=
 =?utf-8?B?dFFmQlYvTUxZSm9TWGYyelI4NGlvRVJ4N0E3VU5nVXJpWkxPUmk5ZmdnYjB2?=
 =?utf-8?B?K2FmRXZ0ejA0OG5DNlJ0WUllZk1KSHM5UVU0U1U5TnRmTG90V1RHMDd6cEha?=
 =?utf-8?B?aFNzRDNESHBnL3htMFVWREpIRnhmYVJVcjFYMDFkS2twNEo1aE9Rdk5KWlY5?=
 =?utf-8?B?RFJ1YmRXK05GRDVsa3k4dlNjbUQybTZnR0I4WFZUNHN0V2RDNWdkbFhINVoy?=
 =?utf-8?B?cy8xU1NDUHJWZXl2TEU5c0hWazJCdFg2UFlqaFVTby95TjFXbnlrYWVjNU9l?=
 =?utf-8?B?TVp6UVRQb3hvT0JBSFZQNzBQYTVRTW9va1NxNWRITExoWWZwa2NQWmJxV3pn?=
 =?utf-8?B?aXNENU5GYnBMWEtvZWJzRlVZOGlMOGNZR3grU0hyanRQVHkvQmNibjFscnFw?=
 =?utf-8?B?NnFoMVNXa3Y2SEhaVS8rZnlBYUVvT3JWZHJ2WWRSOTk0SVEyZDZya2VYdlhC?=
 =?utf-8?B?UFR2c3RaZ2dvem94TUNhcUc5aEtublB4VnpPRU1VN2JacHlNcjdaVHJJYXFD?=
 =?utf-8?B?aVRlYkY4VUVzN0JlZ0lHUEJVaGE3TlE3N09uaXk1eHVKSnRKVGpWTU04KzYv?=
 =?utf-8?B?SVJKbmRpUFp4YjBhSks5ek9tNzVzemd1VXdabitVaHpvVjQ4bVlsMEFtZFA3?=
 =?utf-8?B?ZUpuajFEY2NXcVNPMnZ1bUdoWGZPandVZU5Td256SFZicWZpcjFzakFFaDEz?=
 =?utf-8?B?NG5LMndGMW5mb3g5M3EzYTd1K2pHVlZjWFIxR1dSRFRHTlArMzFQNkhMdFgz?=
 =?utf-8?B?QW5VWll0M016K2hQR0xjNkNweU01eXl1eWJad3NIOHlnV2RSbGJIdU9IbXNy?=
 =?utf-8?B?eGRpeVRhMC9PcEdUaFNLWlRXcEZsUCtVK2tIN1RJbEYwYUx3R0pWNk90ZzNH?=
 =?utf-8?B?b0trMlQxMkNoLzlPMURBWVpHblZtalhiY25qMFVXR0VUWnJ0cFdjRXhxalE0?=
 =?utf-8?B?ZHVvRmh4cWhNR0NXOFVnSzVJUlozM2xvMDF6T3NFaGNQcWUxMzFGckN5WWl1?=
 =?utf-8?B?Um5MSGpyUm9jUDlUV1dPN2V4QXc1SjRkbjk5RXoyMG5aSUVOOVM3cGl1Rkdu?=
 =?utf-8?B?Y2VJK2l3dERjVFFHS2NUNWN5SnRNRG9VSVEwdUNjbklDVTFrdHVINGlIZTdD?=
 =?utf-8?B?U0lRakgva2RHaUFnUkovY3c5V292TEk0OU1RaVlrZ1FPaHQ0dGxad0VvRGxy?=
 =?utf-8?B?cEhCUDgxSUw2djBSYXBLVnhuYStBVFdkMGhWTVJTNzVKTGtUR1FjRk9YbUVT?=
 =?utf-8?B?a01TSVhOTzNMcnlhN1o1YlJLZFNFVzcwd3ZzVzNuQ24vMHE3emlDNkVKZUlj?=
 =?utf-8?B?Q1BaNGNMVnFSYjRCeXZ2VUdTMzNzdkRmcnhka0hPSU1EY2tpUm9Fd0dVOTRj?=
 =?utf-8?B?OHh1eExuN2JjWS9XMmJMamU1RXYwbWJERXhrdVZNRjVzYnpEWTFxWWZLOFRm?=
 =?utf-8?B?N0hZR0crbUlqTGNsamRJTHpVQnVNSU92bUNGVzBNNzZBM2ZNalIxcGZrcUNL?=
 =?utf-8?B?Q3Vsa1lRNi9qMUR4VUtHbFNQUlcybGtKK2t3d1Fnc2lLZnIrU3NCUUt5MVBW?=
 =?utf-8?B?ejFVZWhmbzZUVHpVR0NyWlRJOG5TbG5zZ1ptR3YrdDFseDF0RGlpUVFhQ1lZ?=
 =?utf-8?B?NUd4SmxlWkt0Q09nQ0RrZTE0aWhSQURaZ1hLa3BRK0YvNmtkc0Z5ZWRkQ1Vk?=
 =?utf-8?B?NDdhbDNoSS9BS2dyYVdCZTdXV201d1FPZ1lmVzZMZFRtVEV1YkxiTTBVZjAz?=
 =?utf-8?B?YWhJN2J2VGEyWVdOQm4wV1YyOElEaVVDWm5nbVhBK1NVTUt0dlVJcTNsV25C?=
 =?utf-8?B?b1RvdWpkdjhpc0g4QzBXVndJRjBaODFVOFg1RlZwV25MM0dCc0pLVlZQbkl1?=
 =?utf-8?B?RnJGUXROYmpSVnlHeXg2MDlscmFISjYwZjQ4M2hXVWRqQzYzbnpCRy9VeEhj?=
 =?utf-8?B?QWlkOEtxcGxXaENqR2JmRm42RFA5ZkU1VVptdktNNUJpTXB6NUQ1UlZKVjdP?=
 =?utf-8?Q?s+H7KPyYkw+Ac8V9uN?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1bb731ee-ab1f-4ad2-24ac-08df54680ce9
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:43:18.1737 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NLJ7hIlZYiAics/Jj8uOKiDQuA/AgtBt7ZfJ8cLZHX3A0cN0vi4QKuXRnjRukKBy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8337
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



On 07-Dec-26 4:45 PM, Satyanarayana Yandapalli wrote:
> Reading pp_dpm_fclk on SMU v13.0.5 currently returns an empty result.
> Although SmuMetrics does not provide the current FCLK, the DF P-state
> table contains paired MEMCLK and FCLK values.
> 
> Report the FCLK levels from the DF P-state table and infer the current
> FCLK by matching the current MEMCLK against the table. If there is no
> match or matching entries have different FCLK values, report the levels
> without marking an active one.
> 
> Signed-off-by: Satyanarayana Yandapalli <Satyanarayana.Yandapalli@amd.com>
> ---
>   .../drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c  | 40 +++++++++++++++++++
>   1 file changed, 40 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> index f95b15af436d..9ca3ae32978c 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu13/smu_v13_0_5_ppt.c
> @@ -870,6 +870,8 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
>   {
>   	int i, idx, size = *offset, ret = 0, start_offset = *offset;
>   	uint32_t cur_value = 0, value = 0, count = 0;
> +	bool found = false, ambiguous = false;
> +	uint32_t mclk, fclk, current_fclk = 0;
>   	uint32_t min = 0, max = 0;
>   
>   	switch (clk_type) {
> @@ -928,6 +930,44 @@ static int smu_v13_0_5_emit_clk_levels(struct smu_context *smu,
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
> +			if (mclk != cur_value)
> +				continue;
> +
> +			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_FCLK, i, &fclk);
> +			if (ret)
> +				return ret;

The idea with DF Pstate is once you get the pstate index based on MCLK, 
use the same for FCLK. In this case, you could just break once Pstate 
index is found using MCLK. Only check if you have a valid pstate index 
for printing the current clock.

Thanks,
Lijo

> +
> +			if (found && current_fclk != fclk)
> +				ambiguous = true;
> +			current_fclk = fclk;
> +			found = true;
> +		}
> +
> +		for (i = 0; i < count; i++) {
> +			idx = count - i - 1;
> +			ret = smu_v13_0_5_get_dpm_freq_by_index(smu, SMU_FCLK, idx, &value);
> +			if (ret)
> +				return ret;
> +
> +			size += sysfs_emit_at(buf, size, "%d: %uMhz %s\n",
> +					i, value,
> +					found && !ambiguous &&
> +					value == current_fclk ? "*" : "");
> +		}
> +		break;
>   	default:
>   		break;
>   	}

