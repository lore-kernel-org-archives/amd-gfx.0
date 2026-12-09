Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E94606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 22:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lkx6J1Yi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B22810E8C0;
	Wed,  9 Dec 2026 22:00:28 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010001.outbound.protection.outlook.com
 [40.93.198.1])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 468DD10E8C0
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 22:00:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pGmnOzCl3709xEEjTJNl1CuZz+/ld9s7VA9ErjGDfjiWPn0Bzp0AgoaWVzMDOJrP49eDcXZwIAG0EZt9PjaIE52rlFY9N+DY8UW0EVBpuQcKWTl2KATAoC1Yofynb0FdXM74JDpkm6tRPfqUe/TJ1ne4b7t0qsH0NRcdMCxWyXpqUjP1y7bjSREOEAZ6moznORXCxyigmQpG8nuQP1wsvAoj1ATCNJjzcpsjTtThgh0E99kBgZl2uM/zScNgUSla+AZu4hR7ltzcxfwajbqPj33ONUt1I2oWstWO1OP/EqF581c57uyCqTddMM39pHLu42BwMw0kMuhBEaL5QBDs7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=maWVzJtJ50QF9HFUHgqPpi7n8nx3rOo0KINA1CfwnjQ=;
 b=Nz+0+NrIV7HmfSbTdFFAv59OjsP4Jf9nx34FlrlLn7oY8iFQQRXy7pPOawx4gFPs1Au3kKmUbI/8rseSUUFQikNle+cGiL6MnwdTyX7n25MKxwUHol1C1cbvfmNgchTJAdOZqA5KvhMrT8YT/r3gTPfBJ8TwZcGa1g+eVfD9Rx06Insdw0tOEfXETisQ2GiubtIAEqR9yu6xSRoAWnWs3Sqe5Zsv0nl7hKkJyDDD+C2KfSr3m8scs9Wa1LFspMh8COmIK+8DEVEYKlh6NmRjwRURjIcqXt4vezUTRuzjYCZVKYS+HHVlH+nmp/8KpWYgyvlzhnVq4oOR4SbFQT4R7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=maWVzJtJ50QF9HFUHgqPpi7n8nx3rOo0KINA1CfwnjQ=;
 b=lkx6J1Yixb71BNtrAm2hq/JN+HDCL85P8LckolsG9JKA1VeGD1pv6Bzv77aFg9Vd/hS+tJPm2mGSjxzIuT0m8ebt258mV/nAJOme0kHu0qs8Dq0iVlNxMCBuXAj9snuDPUGdUcR0aJ65z2lNHXqR6jjqg2UG80XpGzPKMwkPB28=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by CY8PPF2831B53A5.namprd12.prod.outlook.com
 (2603:10b6:93f:fff6::544) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 22:00:19 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 22:00:18 +0000
Message-ID: <bd6e8484-4a7c-4742-ba25-73bfaad4d710@amd.com>
Date: Wed, 9 Dec 2026 17:00:17 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] drm/amdkfd: Fix overlapping MQD update flags
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, Benjamin Welton <benjamin.welton@amd.com>,
 Perry Yuan <perry.yuan@amd.com>
References: <20261209013912.3102716-1-Jesse.Zhang@amd.com>
 <20261209013912.3102716-2-Jesse.Zhang@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261209013912.3102716-2-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0087.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:84::6) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|CY8PPF2831B53A5:EE_
X-MS-Office365-Filtering-Correlation-Id: 09527c6b-0208-4c47-2ef5-08df563fd014
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|10067099003|261028144727099003|260925021911599003|260925021311599003|260925022911599003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|11063799006|56012099006|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: oLd6QNFp18BRPvR4FJGIpmsXbuQjdPRo6CR+oVG22DDUfWtaiasY8HZbrNLiCdAoSpXLfM5z5sqCa+CeBF3L556hsh6aP73+mq+W1qrA6JMiPsFCgS5G3/2Uvq+Zead1xNQVSqB3Ma5+85ER3wLXAfBozwXrUqK3AaiRjPYObON+/WXSb3alIebNMUX4TI6gYYE44DU1Onhd6/jxjwAW1lc9B19zhq6REgvDEkq4I9lOetCBlDoDRuoWDgIP6Y03sJrG02sCSkAH86Prb6GVFPz4yX/dRfgQWMzcjrdJ2maHUn8J4ZfPZBDU/kRuZCpNPOb36sm72XxUdYeMEo2XRLqFbl69O10aS8TmwUF0reYdWbNKlOVrT0J3Pa4VVQTm1xmrGHMuHS4n/jM2DOyyH8o+1hML85WAXE/W1EY/QddxObIeuSlyiMs7IGQIETiToW8zXxWLYpxdUXRbys5iXD7wJ83vVLTCpsg9u+mqqp/gjTp1OAsegpW6JQI7nI8w4ygeaY2Xq/8DHWEID2BRUOz3vpiXSXomHup43kA3cSB8JDbjX9a8CZSVw1BQYUl7xCboCs3/0u4T/rpB7qIqDT/0fDndJ2h2NsstRTuDtHH5EY4zNKc/aFkfXwf1Lo2zxpLKJvviKXy/kdRx0Gygm7DYoaLs/68fRzjyawhAk7M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(10067099003)(261028144727099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(11063799006)(56012099006)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MHd1Y01JbVc2SlQrM08xWnpqWTNmb2FaeGhZd1Y3ZGJTMlZqOGlXQ2hVekhs?=
 =?utf-8?B?RURJek9DOGNZZENIN1ZlaVc3eFNxNTduUk9GeHA1cXkyNTVObWNaY0J1eS8r?=
 =?utf-8?B?NzEzUmJHV0dOUjBjRGY0UW14azdaa0ZBVU5WL29GL2FLbk5XWGhvMXFmTEhX?=
 =?utf-8?B?WStrQnZCc3EwbEd5S2grMVpYMVN5dUh5SFFNRVcvZk1SN1VpcEJHeFhyY0hQ?=
 =?utf-8?B?ODlKQVA3UkZlTk92bllneVJsQW9ZdHdvRkk0SnFBb1UxUUZ0dm1uS2hwbmV2?=
 =?utf-8?B?T1RUc25DNzBKS0RxNXBnb1dla1gwZ0JBS2NDenlvOWxqdGdWVUVobnJFSmZn?=
 =?utf-8?B?NVRoeEptOTVEVVJUVVdQVUU3dXRqbnN6YXNPUUd0VWQ2OFpzdi82Si9KODZ2?=
 =?utf-8?B?aEpNSm1XTW9YQjc0NXFuTjQ1OW1sUWpJUlJ4UEtkczE4VmZWcnBZWnhPYTFG?=
 =?utf-8?B?QnpqL0FYL2VyV3NKcEhSL2RFcG54MUNQaXI0eDkxWDVJM2t5N1VWZ3VDTjVQ?=
 =?utf-8?B?K2M3SHNzUkNpZDNsSEhNblJYMkR3WG8xYmU3TmJLZlVmT3pMUHNLcEhWak95?=
 =?utf-8?B?L0ZjZUdIM2U1SmtSU2RHV29BNHYwdnpNQnRueHFIM1RYZ1hDaU55WTlCY1lW?=
 =?utf-8?B?TnFzakNHa29UQUh6ZHc0Ri8yMmIybDk2ZXdkREF5bGtHckhBL2ZTMEtETm5h?=
 =?utf-8?B?eDBXeXgwTk1DRHd5N3gzSUtoekJGQ2c1R1BaM3BXR0pQUzVhbDZCVUdlZjAw?=
 =?utf-8?B?Y25UVkpzblRKbllqZnNCMnJHcCt5SjlzR2o3YTl2TjZ2ZFUvNTYzcE5hV3BV?=
 =?utf-8?B?dDhjRHhJOHVBNTQ2Nit6YitQZ1R3MEwyVVJrc3JYQ3luRnZ6NVkwSnZYSkNX?=
 =?utf-8?B?Ty85dGlnbkdvMDc2eVVHYXk0VnhTcTc3Tmx5RHg3OG5oaWpZWlg4bGEzQ05V?=
 =?utf-8?B?NjUzTDc3K0laWjhjbHhyb1BsdjQrMmowa3BIYzFPbFFkR2RUQ3JHTkZzNmwz?=
 =?utf-8?B?VzNwbXBsNHExK3BzSjhPbThVbkptWlhCYllubENuUk1vRWFKOWEvdTNleDNU?=
 =?utf-8?B?VklUVGNxZEsxUk9nUm1PZEsyUUt4N2xpOUhMVmUzdVdyaFVoZVp6OERHMUls?=
 =?utf-8?B?dE5yblhrWUNQUTRxSWZVZFA3ZlBRaEpRRHRKRy9WdnBsSXRnV1VEaUtoSm5I?=
 =?utf-8?B?cnNjZERBSndCSm1JNURPSVcyMVQzL3dub0h4SUpPc04vTDQ1L3dELzZBQ3Qx?=
 =?utf-8?B?TTcvNE9PNkpEbnZpUnpKa1oyWWtjbFFhVmM1Z2hoTDQwSDZIaWpUOVlMdHZH?=
 =?utf-8?B?Zy9zR3hjdHBhaTdycTRGbXE4MDE1aXdxSitLQ29sWFBhMzZ2MUxEYkN0NklJ?=
 =?utf-8?B?WWNPS1FQcWtpQjhOL3hKQ3dEb3VMenNIQnMzTXdvMnJaY2YwWnNZdSt1TFN2?=
 =?utf-8?B?ZlJPT2NvbVU0ZDcwRVZZR0U5NWdFeVpyR2hkQjg2dmI5dmNaczhwNUUzUmpw?=
 =?utf-8?B?dXlQYkVBVVhkcnBQSFhpS1ZRUVZJbm5IQlk4MGdqQW0vQkFHM2oxSzVUdjJn?=
 =?utf-8?B?RDUzaHNWbm50WXRrbExXdmVqdngrS3ZYK3krRkZaUHdEaUsyWHFwTVhkditE?=
 =?utf-8?B?ay9JV0tJMGZPdVNDc2NCd1lVMWY5SEVJOUNxQ3FFWTVSWEY2bFY4K3lSb3Zv?=
 =?utf-8?B?YzBRNFoyQ2VwVHU0Qm1jSUIzeTNoUWN5ejRhWS9kODNzYTVNbGZ5ZVFyUnFB?=
 =?utf-8?B?d1pRUEd0RlBoOEY1SlZCOWJneVhLR0haVGNUaWl1QXh6RVR5ZW1PU1cvWURC?=
 =?utf-8?B?UCt6SFpZeFI4bUYrQWg5YTd4RnpXZ0tuNHR5ZU9kNzF0aUpkYlBEcGl0R2Nn?=
 =?utf-8?B?RGdabU1rQWFQRk1uWWQxWW1LWnFoamRyVGVNZm8wOExkYUgrdDFPUzVBRlFC?=
 =?utf-8?B?YTZSV3hNK004eEtPT1EyUTVnTE53dzRWd1lPYkJSUFZwaHBNRUQwOHV0Ulhw?=
 =?utf-8?B?Ti9jSFlCaDBmNCswdkZUY1ZFN01ZWkE0NVBvaHNVU2g5WUg2aXhZRHlXbFZW?=
 =?utf-8?B?TXhYTFZ6VlFpQTlEMTBmYU9NQzM1eXg3SFl2a2kwczlJSHhZK3dEOG1STnVI?=
 =?utf-8?B?emJzbFlxTVFVQ2Uxa0Z1di85QlN2dXZrOU5MTlJSMkZTK0xqbUFyL2V3VkZi?=
 =?utf-8?B?bnpmZFdNeCtIbW9WemVuSUt5ZWovd0hTR0tXdlgwN3UwUTEzQm5hWlB6bHh3?=
 =?utf-8?B?aW1sRWl1S2oxMlVyUFlaZ09NbGpncGZpMDRndnM1UStqVjlhNi9WcFJKdEhR?=
 =?utf-8?Q?APCaviTG/RDjDJDuiF?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09527c6b-0208-4c47-2ef5-08df563fd014
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:00:18.6424 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E5+8O5lfB8WaFAjikzdsi5sJGN0QRTrKPM+7NaUXR2F5uG31t+wTMh4xqgMbzEQIwO9/PkSvzUtQ40psOZ43xw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PPF2831B53A5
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

On 2026-12-08 20:38, Jesse Zhang wrote:
> The perfcount flags have values 5 and 6. On GFX11 they overlap the
> debug workaround bits, so toggling profiling overwrites the queue's
> CU mask. Give each flag its own bit and test the perfcount bits so
> they also take effect when combined with another MQD update.
>
> On GFX9.4.2 and later GFX9 devices, update_mqd() treats a missing
> GWS bit as an unbind. With distinct perfcount bits, profiling would
> clear FORCE_SIMD_DIST on a GWS queue. Use explicit GWS enable and
> disable flags so only a bind or unbind changes FORCE_SIMD_DIST.
>
> v2: Use BIT macros for the mqd_update_flag. (Felix)
> v3: Add a GWS disable flag to preserve FORCE_SIMD_DIST during profiling.
> v4: Test both perfcount flags as bits and group the GWS flags. (Felix)
>
> Fixes: e3de58f8fd5b ("drm/amdkfd: update SIMD distribution algo for GFXIP 9.4.2 onwards")
> Fixes: a789761de305 ("amd/amdkfd: Add kfd_ioctl_profiler to contain profiler kernel driver changes")
> Cc: Felix Kuehling <felix.kuehling@amd.com>
> Cc: Benjamin Welton <benjamin.welton@amd.com>
> Cc: Perry Yuan <perry.yuan@amd.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>

The series is

Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>


> ---
>   drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c      |  4 ++--
>   drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c      |  4 ++--
>   drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c       |  8 ++++----
>   drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c       |  4 ++--
>   drivers/gpu/drm/amd/amdkfd/kfd_priv.h                 | 11 ++++++-----
>   .../gpu/drm/amd/amdkfd/kfd_process_queue_manager.c    |  2 +-
>   6 files changed, 17 insertions(+), 16 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
> index 922615b713a9..756b5fd15af6 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
> @@ -226,9 +226,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
>   		m->cp_hqd_ctx_save_control = 0;
>   
>   	if (minfo) {
> -		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
> +		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
>   			m->compute_perfcount_enable = 1;
> -		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
> +		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
>   			m->compute_perfcount_enable = 0;
>   	}
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> index 62c3023152a5..7145044542f7 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
> @@ -263,9 +263,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
>   	if (mm->dev->kfd->cwsr_enabled)
>   		m->cp_hqd_ctx_save_control = 0;
>   	if (minfo) {
> -		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
> +		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
>   			m->compute_perfcount_enable = 1;
> -		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
> +		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
>   			m->compute_perfcount_enable = 0;
>   	}
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
> index e18c86c87d1c..2419073c8225 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
> @@ -323,9 +323,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
>   		m->cp_hqd_ctx_save_control = 0;
>   
>   	if (minfo) {
> -		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
> +		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
>   			m->compute_perfcount_enable = 1;
> -		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
> +		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
>   			m->compute_perfcount_enable = 0;
>   	}
>   
> @@ -336,10 +336,10 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
>   	set_priority(m, q);
>   
>   	if (minfo && KFD_GC_VERSION(mm->dev) >= IP_VERSION(9, 4, 2)) {
> -		if (minfo->update_flag & UPDATE_FLAG_IS_GWS)
> +		if (minfo->update_flag & UPDATE_FLAG_GWS_ENABLE)
>   			m->compute_resource_limits |=
>   				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
> -		else
> +		else if (minfo->update_flag & UPDATE_FLAG_GWS_DISABLE)
>   			m->compute_resource_limits &=
>   				~COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
>   	}
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
> index 5ead0d5613b6..a406358ba88f 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
> @@ -239,9 +239,9 @@ static void __update_mqd(struct mqd_manager *mm, void *mqd,
>   			atc_bit << CP_HQD_CTX_SAVE_CONTROL__ATC__SHIFT |
>   			mtype << CP_HQD_CTX_SAVE_CONTROL__MTYPE__SHIFT;
>   	if (minfo) {
> -		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
> +		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
>   			m->compute_perfcount_enable = 1;
> -		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
> +		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
>   			m->compute_perfcount_enable = 0;
>   	}
>   
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> index 291d7b89ca8e..10bb14b08824 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
> @@ -566,11 +566,12 @@ struct queue_properties {
>   			    !(q).is_suspended)
>   
>   enum mqd_update_flag {
> -	UPDATE_FLAG_DBG_WA_ENABLE = 1,
> -	UPDATE_FLAG_DBG_WA_DISABLE = 2,
> -	UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
> -	UPDATE_FLAG_PERFCOUNT_ENABLE = 5,
> -	UPDATE_FLAG_PERFCOUNT_DISABLE = 6,
> +	UPDATE_FLAG_DBG_WA_ENABLE = BIT(0),
> +	UPDATE_FLAG_DBG_WA_DISABLE = BIT(1),
> +	UPDATE_FLAG_GWS_ENABLE = BIT(2), /* quirk for gfx9 IP */
> +	UPDATE_FLAG_GWS_DISABLE = BIT(3),
> +	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(4),
> +	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(5),
>   };
>   
>   struct mqd_update_info {
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
> index 6a9d7d31c8d4..53d7b7181d35 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
> @@ -161,7 +161,7 @@ int pqm_set_gws(struct process_queue_manager *pqm, unsigned int qid,
>   	}
>   
>   	pdd->qpd.num_gws = gws ? dev->adev->gds.gws_size : 0;
> -	minfo.update_flag = gws ? UPDATE_FLAG_IS_GWS : 0;
> +	minfo.update_flag = gws ? UPDATE_FLAG_GWS_ENABLE : UPDATE_FLAG_GWS_DISABLE;
>   
>   	return pqn->q->device->dqm->ops.update_queue(pqn->q->device->dqm,
>   							pqn->q, &minfo);
