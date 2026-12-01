Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9695606A322
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 14:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YKzV8i4t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7E6FD10F918;
	Tue,  1 Dec 2026 14:10:52 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010068.outbound.protection.outlook.com [52.101.46.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 844F610F926;
 Tue,  1 Dec 2026 14:10:46 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kzjmFdXMjWZ2ftHuVFFqn9R6mdtCjEWvPF8DeInEyGt51cj5XhprK0sW8n611SzQ4zbyTIK92t+LK7RMZkYTVscw7cxdvCMDHy6Rkw9+CmoNtDJJWpVGY9Jo5yVLWUL7J0dpolSoFnPhXd/M4xFQX7dKpBG8/ZxN3hrRlLlXrQ+du/X581LQeuG02wThf93PCXtZC8fDuWL/N5QBHMvfVNtZ8Pl70rguHJUrrGnRv88ZDhj8SVsdpvrnHWr47WSqzkcZtNv4IBc7n4g40+xG83Uwd/Evz3BlmN+yFLq1SoDLEDutd+gaI7HX7SVuieXgpGFlBzpax2o+gfyzjK4ufw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4KwJB0FOkY22aFK0gcGVEVqj2PE1GuujLHxGIdJXesQ=;
 b=iVVuSFjryZN+zU2DpRQ3n1BEEl062scaCjLSW82lV34T/6eAzNsBMvz99Llpv+y9h/MAmi8KQ/7xHCxaAHJf2hHWgHJpRrRtDFiqWoebBO77szdjEkfdnlVuKglUxuUPVE+6NpE+m7DhdR2/mR5YtDXCycoDGyEMHpQYhVrpwu5GiGkh/wBvSxpLF9PCgvhebHSLjaEKTAm2BmPj+qXAoBW6a3vmjvCirIFN0jkpQWX9rUJyBNl+mXk0VIKUAWqF3EoE8T60hRz6MCZfFuQ5ucE0eSHNkkdxwLRYode4/U2M/+qg5Ek/iJR/dzleqrb0EU+ee8u24oT1FViiSPxGfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4KwJB0FOkY22aFK0gcGVEVqj2PE1GuujLHxGIdJXesQ=;
 b=YKzV8i4t0UuzfXollUokMcLGUVb+ZYzx9ZPFkmKI/scbQ6IgDwfsSwfZL/M2MBrD7b2UJnD+v1Zegykuwyoj1fCbpB1lG6OtDM9uzyCphqiahPJDYLe+3J077ax+C88PN+WLgS+CE7R/ehrkpzM449StumdRsITLyNfuIMdp9Zk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CYYPR12MB8870.namprd12.prod.outlook.com (2603:10b6:930:bb::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 14:10:34 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 14:10:34 +0000
Message-ID: <64705913-aeb2-40e0-9ebd-5a22da974ce8@amd.com>
Date: Tue, 1 Dec 2026 15:10:26 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] drm/amdgpu: Fix timestamp misordering
To: Philipp Stanner <phasta@kernel.org>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 Alex Deucher <alexander.deucher@amd.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Matthew Brost <matthew.brost@intel.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
 Shahyan Soltani <shahyan.soltani@amd.com>,
 Ruslan Vagner <rusya92266@gmail.com>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 Gustavo Padovan <gustavo.padovan@collabora.com>,
 Chris Wilson <chris@chris-wilson.co.uk>
Cc: linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, amd-gfx@lists.freedesktop.org,
 stable@vger.kernel.org
References: <20261201091712.716354-2-phasta@kernel.org>
 <20261201091712.716354-5-phasta@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261201091712.716354-5-phasta@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0244.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f5::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CYYPR12MB8870:EE_
X-MS-Office365-Filtering-Correlation-Id: fe65d5e3-b891-40c7-cedc-08df4fb4dd8e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|7416014|1800799024|366016|23010399003|5023799004|11063799006|4143699003|22082099003|18002099003|261009223027099003|921020|56012099006|260925021311599003|260925022911599003|10067099003|260925021911599003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261102123227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: QFljgy1KqZ/HujNTU3Y9AQxxWoCcl8DSfPcPAFUGzAuO3WNtMjDrVknWqaKhiLcNKkOEb/6e1wsWDFBvKDWf9Rs7cx2e7oZmY8FNfatR2N8bxxL4WpfeswZLSO7KJ0fMw300dxvdzjdHRGKJz6drMKs3ng5Ha0ZBEnLzuY+ZqajntMHC5/C0Ds9fajia0KoQ0APMJ+uzUeacp55fEJDU6uqSHxLObaH8D5Apvv5VHHQtQHgUJPIXyPDy5If0gKO1THAkE2cy3ztAkqTiVaMEO9LSnvUN2VAFywQSNWmRWhEzuiWr09ES3UUstCZ3Iim/YWUShjpD4n4s9YxLoxsQdd5C23n1VlB0lLv5tkhtUIsfl3TtMYQ/MY12xeG2v8qUxYlaDr1lrsWB1ZMyGfah80S56VVMLLiXBanDZmaKNaO/DzLj2FSDLB2SiqwCMTUXVLj8zokPxdyvKxfJ8RPPG2e/g5Gel8WieRB6peaG/dNyUihcqj832PtBNIItyf4qB8R1mNeGKpBobgNGo70Vvc2eGHfGwkG3UYvvZki/HrqKZTbJjOsRUyRC5k4TVhRcLsSQTRs2pQI5FlJ+h7XkA6xq07jr40HYuuKpjDpXVSsqXg5WGFywGgYpJ1knHUP2qyeoVMWjrbZWcUuUGxTqRv+Q8tKo5phU1q3l9flzJPx/QaIn2Q1fuNSv/jbJIhwASuVp38WlrCU5P1XXKkONQQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(22082099003)(18002099003)(261009223027099003)(921020)(56012099006)(260925021311599003)(260925022911599003)(10067099003)(260925021911599003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TVAxVUpWa295WGplVzRoc0h0a0VQQ01qK3dPbHpiQ3R0RC94c3ZIRmduN0l5?=
 =?utf-8?B?bitBREIyZ0xyM0JnTTRFSkRSZUowSU9JMmM1RXJuMTZrNDZOS1FsTEtOMVhT?=
 =?utf-8?B?WVdDNU14YS85cit5bUZJTUFqdm1sUVVnR3BndnNoa0xBbnU2UEZLVFRJc1Vo?=
 =?utf-8?B?QnE0T1lqc3NsWmltNXVjM092ODZtNm92Q0RBbGRiL0JQQ1FvUEpncWI0UjNG?=
 =?utf-8?B?TzRVb2VvckV5bTh6cjVyWWFMRXlsdTBQZHppS25WSkhJY0FiSXZybDBBSEdQ?=
 =?utf-8?B?Vlk1WFFaZ1VQcDhoeWs5ek5LYTdSbC9wMU5hdUlROCtRM0dwTmVSeVZBZElU?=
 =?utf-8?B?SG9UaHhwWFVQYkRwRklDQ1JUQmY1dW5wbVRzMVNwdTY2L2RhMzVCaEhXcjRX?=
 =?utf-8?B?Q3BRa0dIWGlBRVRiMHd2Y3FyZTJmMlpTNTE3WHNVaGF3dmxUTy92ZnBZKzYy?=
 =?utf-8?B?YjEwZWdXd241RkRqM1dvOUsyTE5RSlM3cVF0TWdPeWMyZ0dLSTgrMWNPL01K?=
 =?utf-8?B?dUQ3WDVoV1ZDbG5LVWJnTGFiQlh3OTZZSnZaMllhdGJyOUxxbXZ6cTJIVHZu?=
 =?utf-8?B?T3oxaDNqTjJ5MzZDaVk5eFgrd0hlckRtUmJuZE5wd284amJjbC9RR3ZSdW5h?=
 =?utf-8?B?dGVvWXR4RXBvbjRBbGNPRHhXY2loR04rc2R6ekpVRlZkcDdmWFJRNjl4dXRP?=
 =?utf-8?B?RWRidURnMVI1VkpHUmZsbXRCZFQ2ZGl3aHZrU2RRMXd0VldYZ3NjQWpFM2w1?=
 =?utf-8?B?Sng4TGptYThzN1NJRjJmSEFSTzE4Q3lROERWOTFYdDlIOWFYVkQycWw0NUFX?=
 =?utf-8?B?VTBJMVo3Z0JCckQwcmpteno4cGZySDBqSk1VSlc5MEQ1Sm9OQzhWdmV3VEZK?=
 =?utf-8?B?UThlMUVyMjQrYytBQmk0SWlHU2p1QnQzOFF1dWFaSmNsUWNsMHdYa0ZTdmI0?=
 =?utf-8?B?SE1DakhUZnpsNktGQmtyTFNJN1FySXFUV0ZEZjdwK1pwZjV2Y0cvSlFTUGhN?=
 =?utf-8?B?VnZKMmVReVNtTFdMSWVzdE14TGI1UzlXdDNmNzhQUWdjYnBqK3lmeDNmelhr?=
 =?utf-8?B?UW9RcHFsYVZFTCtxcGNvVlNPSEZsVjNXWDVxYUxLRnNmR0lDeDdkL3RQSWJ0?=
 =?utf-8?B?akZEY1Y1bnRZc1NWUW1HV1ZWd29qSkZOTHdXbTZ1dm9GaVNkQXpzWE02Rjc5?=
 =?utf-8?B?NWpvckJCZVJHakpvN3lUZXZJNVVzMStrd3l3NzQyb28vYTFkd0kxNzlZbG90?=
 =?utf-8?B?Nm12SXE3VGIwMms2MmRSdTZGbWNFQ1BBTW5YMVBnUHhSVW9LYXIwODI4emJW?=
 =?utf-8?B?ajgwbkpuV1U5YmMzNlZNQXRKMVM3YkNFY3lCM25YbGh0VVN5cTRkekQ4ZDZ0?=
 =?utf-8?B?aFJBdVlES0JMaWNlUmFCRTJwL2E5N2JDSDBRSkpieUt4N21rN3lnUWo1M2Ji?=
 =?utf-8?B?NXp4RUpuSWNqd1FyQVA1N1BmUk9ZNjlZd20xeGZsN0tvYkRtT084Y3dMekM4?=
 =?utf-8?B?UjVPdGNmdkxsK2tKd3dhMFZuNG5OTVM2bEpJS3VmRVFlVGxUMHhXSnFjYjdt?=
 =?utf-8?B?UFhkOHB1MDJvWVBvckIxeEhkOHhDekNYb0xUNElFM3BZVTEvb1VtSUgzS3Zw?=
 =?utf-8?B?aTg4Y0RxdkJ1M0Q4VWFvQWlMSnN1MEdVUHR5R0theCtVaGxvaS9RMDRlSWVT?=
 =?utf-8?B?QzVBN2wyQU1BTTlEWU9TWjFPbDFnUjVwWmp3WnVKeS9kNUd5bXNQVVJESEk3?=
 =?utf-8?B?dGVsZll4OW5DcS93b1haRExHL2hsWlpNeFpibnlxZWtuMEJSRVM0NlVodWMv?=
 =?utf-8?B?NjhlYVpqdFVnZ285cjlSMjNQRS8za0lhL0I0WFBuNW04ZVk1SXU2Skc1Umdk?=
 =?utf-8?B?aDJOS2hsa0w3YU5CeXk3b3BndE8zNWpma3hRV0pjMG1YVElTQlEzTjBxU3Yy?=
 =?utf-8?B?Wi9HMFdrYlFwYmsyOFlFVFJsRDlKOWNwRVRqcXl1djl1RGxWTDk3RlJiSVlU?=
 =?utf-8?B?ZDZ3NEdQUXpaVTJ4N29RUUtMbDRYbWhDZTBEN25TWUZyamV1T1YrVGxhbk8w?=
 =?utf-8?B?amRRK2V1Z0JVYWVWVlplbDROSzRJTUM0YjhYYndIQ2hNL2VSMkxrSlpjNFhX?=
 =?utf-8?B?SDRSaHk5dVk5NElMeit1dkpOc1dacm1SWHpKNk5oTkE4WHNYcHM1N2hKaS9T?=
 =?utf-8?B?bmk4VG11bWtOUGhpS3F2N1lsRFBUMHhYSThBRit5TW42YitxM0VYYmZNSjRP?=
 =?utf-8?B?UjVaUUY5ejNNNWRkZEVlcjdTRDU3WFl2U0RYazFkTDd3NlJjeFAwaDhRblpz?=
 =?utf-8?Q?bAZzhO6QOjSDkf+itr?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe65d5e3-b891-40c7-cedc-08df4fb4dd8e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 14:10:34.5527 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: boE/HLJd2QeROhGLV3wvkc2oflxCDA3L8M3bGiE9C/YoWVOilmx+QfaRqybig6b4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR12MB8870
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 10:17, Philipp Stanner wrote:
> dma_fence timestamps could so far be written and read without any memory
> ordering, a bug that presumably got overlooked because x86 is strongly
> ordered.
> 
> The current misordering allows for the bit DMA_FENCE_FLAG_TIMESTAMP_BIT
> to be read as true before the union containing the timestamp actually
> gets the timestamp set. Thus, amdgpu could interpret the list-head
> pointer in the union as a timestamp value by accident.
> 
> Fix amdgpu's manual timestamp evaluation with test_bit_acquire().
> 
> Cc: stable@vger.kernel.org
> Fixes: af0b54167009 ("drm/amdgpu: Convert to common fdinfo format v5")
> Signed-off-by: Philipp Stanner <phasta@kernel.org>
> Reviewed-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> index 2f0349233695..415f23aa08a0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
> @@ -177,11 +177,11 @@ static ktime_t amdgpu_ctx_fence_time(struct dma_fence *fence)
>  
>  	/* When the fence is not even scheduled it can't have spend time */
>  	s_fence = to_drm_sched_fence(fence);
> -	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))
> +	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->scheduled.flags))

That one looks unnecessary to me because we don't really care about the timestamp value.

Christian.

>  		return ns_to_ktime(0);
>  
>  	/* When it is still running account how much already spend */
> -	if (!test_bit(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
> +	if (!test_bit_acquire(DMA_FENCE_FLAG_TIMESTAMP_BIT, &s_fence->finished.flags))
>  		return ktime_sub(ktime_get(), s_fence->scheduled.timestamp);
>  
>  	return ktime_sub(s_fence->finished.timestamp,

