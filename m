Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DD9606A331
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 15:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=eFzNhoYp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49AFF10E4F7;
	Mon, 30 Nov 2026 15:52:20 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012017.outbound.protection.outlook.com [52.101.53.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DACB10E5E5
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 15:52:14 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DOgRDCX4c1wEJK14LLaWSyIoh/A25kkS46hvGoRncw9iH8oVEkNybiB/4y56U5sJh+zk8AL2wL3MCPsvmdTxoDvCX/61DnvdqJsDnBvWv1tN5OzH65ZKGsgYNwqEvm01SCcrI0HeIt0NTVY/VuOkUxtroN76zn1Py8PqyY/tmxRRKDxg/A91ZQA25QAJ7FUhWkStPn7u/ZGn62PBx7NCJ+FueP7/1gilMGFNNQVfmgRoRM76GTA1LAEf7xxbRVGkgBNEUZzw50Ttv5b617s4hlfpWiap7szQmhXGT/D0kzf88dinC5PjaATbu0ZVsnSU75POlzE0m0VZtB2+JS/lhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3RgNvXGwBEEIVIceOk+Ehg9722WxHEmUzuDdTjCxPw=;
 b=US4n1tcC1Q3LzPZmXSaODV2xF80ZHnUX7Z4WGMdbPP5U17cgoW/rhWWL9VzFG42ribCxjA32RAzSe1WSa8oOWOcTyE7pOQdzlXrm3KmrQckdQqWpUhoXB7Gx39JCeJXQ+qVX1LrLWtRVgukTOmQA7ygTKncJhLN5ur7+V9i2DqlrdbBlJTlLp1BJIHbb8N/r5Cfsu72RdquIOLxc//sjVP6JDD/JgprcA1prtnJ9mSdsJzoK6qRIyGcOMi+fbIXmvhu8uweMLpGzd+5IRvaIIX5yikNpHF9KSIzIkl8LW6FsPklnHFJQ65hZegpy9iBX9tWC+6nZ3BRC9+KWQrF8Jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3RgNvXGwBEEIVIceOk+Ehg9722WxHEmUzuDdTjCxPw=;
 b=eFzNhoYpkTZaneGKDaVv6rVXanom7N9u+nnB3dZW0JzP70s10LVJoVvcnhibE7ahZvMKiiqyasHok87wvGvZMoyGYlKaHc+Y5gwz/K8AXpMjjAG4eJl+CzloPuhEXNM6uX78l+9FmmguKwGFVZEc4HvpMhOacrxDtXGybttEOgU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by BN5PR12MB9537.namprd12.prod.outlook.com (2603:10b6:408:2a9::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.10; Mon, 30 Nov
 2026 15:51:45 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 15:51:44 +0000
Message-ID: <4d5c0e61-ac5d-41ae-a282-cbd5918f2420@amd.com>
Date: Mon, 30 Nov 2026 16:51:41 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] drm/amdgpu: Don't let clear jobs inherit entity
 errors
To: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>,
 amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com, stable@vger.kernel.org
References: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261130121049.26541-1-Arunpravin.PaneerSelvam@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0027.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:c9::8) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|BN5PR12MB9537:EE_
X-MS-Office365-Filtering-Correlation-Id: 8090f916-2366-4d71-9241-08df4ef9d580
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|10067099003|11063799006|261021121427099003|261021123027099003|261026121527099003|261102123227099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: OnfC7/7ZsWwDmkwAqM+HKMyYpOqO66SFIj49eWiCEigMsKiFjQbCtqB5Dbt8Jo9WH1FwtcApv2SazYj15rXddXF6dEABiV7LbbdQt8Ka/UkaPefiYlmu5YGkKRL2DZ1NaLoBTv4tUx1yTvjSZO/lmLCr/HmyTHp+ZIyBhBGVctUg7FukSBvh9q1qJec+uVgE3DU6HUxp0Qj+Bo2jiQJi/lYgOT+jJD6ubp8hNuQikgbVtPzisPjVfBBrVSox+HK0S/JmlvmG/EnQv/J6tu9pt+blw3VXSJiErL8GFbBAZrBKm+G03xLxLiggrmBpkDGVzTEKtONiX+83EQLPjoY543b0JloUbIll3KYtmz9ChvuA737W7ZaHRNs6r3RXMYzEGP4NQVPFYVV69R1WvBwC3Y4I8veqskg3jUgCPMpJeEiXGImwL1xrogL55p0MmvWI4Nk3AAeTyGrd8f+KPLusm+0sJTtmNs4LxSZQnkIa0zJkeZKiPw8suQOKtGs7JzuKRYyDRUrW0MRv9T32SDI8vH9Zlpn0hbQNmxN05WP3YA3bFmmDPeEyFHAoI4MauPB5yEUFjSoFRubWltWT7buX9OTeTHlxmhEv3VUAIJbLkkdvmiFVsllw3lfyXahkqnV0
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(10067099003)(11063799006)(261021121427099003)(261021123027099003)(261026121527099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkhFbHRvNjcxK21TSGNGREtybi95aGwxZSszeFFJaTQ5eU1CZVQ5NHhrbXU3?=
 =?utf-8?B?T1BhZ0pxMXo3NnR3UUJNa2hTNThpWFJ2VDF3anQ4Q1ZtaHFWeEx2SEdpZDNy?=
 =?utf-8?B?TTM4QTJPNUFwOGFBZ3pWVEJ6MkZYZGNYdHBFZVUzU1E1c2tienNwSVVYbHk0?=
 =?utf-8?B?ZnprdWdEcWMwYUpULzN5NjAzc015K3NXNEdRbkhwUW1UNncwcUJCTWZwYnpV?=
 =?utf-8?B?MXZRRTB1NmJBdW5RYmpVVHRBaWQ3dnU5QlZqS0JXMEhhc3lNUUtKbnpXMlB3?=
 =?utf-8?B?WHMvRms2b2Y2WmdVaXJ6RENIQ1lCa1hYL0k5UytYNHVVbUQ1bmYrNDllRFhv?=
 =?utf-8?B?dlNRYU1VWDVDMFQ5OVZRM2NRMHAxZy9jaUlSTzlKV2xWclJOeUdUMys4Umx2?=
 =?utf-8?B?Nkhqam1mdFJaU2UvYUVRbVd0aXhyQ1VjQklleGhHazVveUZKTGJxbmU0YkpV?=
 =?utf-8?B?Q21hUWxiOEcxb1lWek9NWFlZRElObnc3SHZQTGlvRUhEQm41eTFrYXlZN3kr?=
 =?utf-8?B?NTcvRHd5STV4K2dkdnBEUFU0RFUwQk1qWFZ4NS96UExCMld4bC9keWdmem9D?=
 =?utf-8?B?ZEIzVWVGSVhEY1lKNDA1TmdiemNuWXQrUy9aMHdZZW5CVGJPZnhlZ1FLQjRw?=
 =?utf-8?B?SHI5YUVZMnRGS3ZrRDdPdm42Q2ZSS3Yrb0FXOEkyWmZ5ZE93dlRPWnJmR3dM?=
 =?utf-8?B?am5ydEFWTDltdTFuS2U2ZGtKN2ZvN2NzZFhRMEU3bmlXU2VEMTA4T1V0aWZL?=
 =?utf-8?B?d0RONDBzano2aUhhNWhLY1NqbFVXMlVTa0ppWFBJNEtWWTRnWXFqdmpLbnNE?=
 =?utf-8?B?Z1VIc2RJQktWRU0xdWlGaDdxZkVjRk8xNHEreVRiWjVLU2l0VjA4dUIvVVZ5?=
 =?utf-8?B?OFlQZjhBbCtEdWN2a2hYZjJSK1MrY3RBdmlNVmNOVXVJK0U3SkYvWXdOMG9F?=
 =?utf-8?B?OTVmbjV3TUlqem4vdjZIdTRINnQzQWFlOHNJSzFhcGhOYVpJQVVaUzFaWjVy?=
 =?utf-8?B?aHR1TGdjRWlPV2FrRVcyQzlOb1hZQktVcXYyaFZFakxyMWJNZ214bXBpMW9w?=
 =?utf-8?B?QlI0MHBDVzE2WXdDQUUyNE1EV2cvdW9rd3NZK21kOFRqQWtVUFZSYTA2TW5S?=
 =?utf-8?B?M0xnY3MzMStsWm1YenZraXZON21qZW16SWpmTmNwYUlFanFsaG83c0JtYnhP?=
 =?utf-8?B?N2dlNU9BQ3FYUVcxL3ZsNnlGVUlINE1KZlJjbi8vazAzcW11NVNFMWpzZTBL?=
 =?utf-8?B?Qy9MOGN1L1dGMUY2djVPZmxHY3VkcFl4NVNucTdQbWdCR0ZXckFBK0xMTFh0?=
 =?utf-8?B?aEhkMHpoc3d6T1Y5aHVOVXNxV3daU0VsN2Nla3pPNWZ2SEEzS0NzZEhmQ0VS?=
 =?utf-8?B?ZjJoeE4rYlBkaWVSUFdzbGZuMklCK2JmWHRxZERtNHZQWWw0UDdzeTNEeVc2?=
 =?utf-8?B?dmZrUHBIbHdaVE1WUXFvcE5FdmNrbG1PSkNKVytySEN6bmFWMitxR3E3Z1lC?=
 =?utf-8?B?SVlmQ0t0MzBHOXBaU0JVbk9PTzFHazIrZkVFUFhBd1hETG5xeFFzNzhFWWpH?=
 =?utf-8?B?bXRVV2MrbUkyVnRvRXpEZ3JZV01tTEJuSjY2Tnk2RUd0dC9peTF1Y24wMW9Q?=
 =?utf-8?B?czdBd1dJakRiSXR3dC94NG1wL3J1b29ZWHJGRW5ueEdpRHBZWkIrdmtVekh2?=
 =?utf-8?B?SHN1L2JYMm1iZzExUFYvbXFLNkxLWXBRQmMwVlVTVlV6bUs4M1M3Qy9ZSkNM?=
 =?utf-8?B?amFnUGtkNmYwZGltdWhQazg1RW1veVEyVW5aODRPeFdhUUcrM3l0Z1J4Q3Jp?=
 =?utf-8?B?NFdKckY3TXN4cEt1Wis1bndVU2huYjUxb1RjR0E1TlMyY3lsSnV4dUxUTHpz?=
 =?utf-8?B?SEdYc0doZVgyalh1N1pLMkN4Y0piNXk0VWZWUzBtakkrcmcxS3BQYXU1SExZ?=
 =?utf-8?B?bXFsYUVCczU1SHNEZ01QOUd3UWkydUxzWmN3cFVRL1cza3pDa3AwOG5URTQ2?=
 =?utf-8?B?OHFseC9uZkZrSWFYT29qOHFRMzVNbkRRNkxOazl5L2pJTnBPN1RqbTVaMENN?=
 =?utf-8?B?cFlQRkM3bVNxbHJMampTTGVlM0REbTZzQlB0Z1EyWCsrTlpySVRqTHQxK3Qw?=
 =?utf-8?B?Syt3NmVqNUprbSt2MzdEa3M2Sm1YSVRWM0FFbmZOeDMyUjdLWkE0NXZrT2lB?=
 =?utf-8?B?V2grb1MvNmUxVi8vbTY1eDJZZVd2UWhQQSsrSlc3dHNsNGJtWkFiVXdjdDU3?=
 =?utf-8?B?dzUvL0NWMVlDNFBSeUJudE5iSDFuSThKMkI2Y3JwZTl3QjdvUm11WXQySjBx?=
 =?utf-8?Q?lptWNCKfJNw6/XShQc?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8090f916-2366-4d71-9241-08df4ef9d580
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:51:44.7803 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KmCqOpFDwyNZSUZZP8BtqNEOXIjavWUUx95u5aqCcslcRU4kViENqr98IFRl+UnY
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN5PR12MB9537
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

On 11/30/26 13:10, Arunpravin Paneer Selvam wrote:
> After a GPU reset, a clear job cancelled by the reset leaves its error on
> the entity and every following clear job inherits it and is skipped, so
> freed VRAM is no longer cleared. Clear jobs don't depend on the previous
> job, so let them ignore the entity error.
> 
> v2:
> - Split into multiple patches (Christian)
> 
> Fixes: a68c7eaa7a8f ("drm/amdgpu: Enable clear page functionality")
> Cc: stable@vger.kernel.org
> Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6141
> Signed-off-by: Arunpravin Paneer Selvam <Arunpravin.PaneerSelvam@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_job.c | 8 +++++---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_job.h | 1 +
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 2 ++
>  3 files changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> index 8689a3c933b2..b186b5b73de2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
> @@ -391,9 +391,11 @@ amdgpu_job_prepare_job(struct drm_sched_job *sched_job,
>  	struct dma_fence *fence;
>  	int r;
>  
> -	r = drm_sched_entity_error(s_entity);
> -	if (r)
> -		goto error;
> +	if (!job->ignore_entity_error) {
> +		r = drm_sched_entity_error(s_entity);
> +		if (r)
> +			goto error;
> +	}
>  
>  	if (job->gang_submit) {
>  		fence = amdgpu_device_switch_gang(ring->adev, job->gang_submit);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
> index 18e788f0e790..1947d650cd7f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.h
> @@ -75,6 +75,7 @@ struct amdgpu_job {
>  	uint32_t                preemption_status;
>  	bool                    vm_needs_flush;
>  	bool			gds_switch_needed;
> +	bool			ignore_entity_error;

That needs a better name. Something like kernel_job maybe?

>  	uint64_t		vm_pd_addr;
>  	unsigned		vmid;
>  	unsigned		pasid;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index d5c1d044403e..346e7be57fd8 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -2647,6 +2647,8 @@ static int amdgpu_ttm_fill_mem(struct amdgpu_device *adev,
>  	if (r)
>  		return r;
>  
> +	job->ignore_entity_error = true;

We should also do this for copies as well.

Apart from that looks good to me,
Christian.

> +
>  	for (i = 0; i < num_loops; i++) {
>  		uint32_t cur_size = min(byte_count, max_bytes);
>  

