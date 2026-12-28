Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29D3606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 11:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=hwz/AHWf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6FC9E10EDFD;
	Mon, 28 Dec 2026 11:38:51 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011070.outbound.protection.outlook.com [52.101.62.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0AAEF10EE00
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 11:38:45 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mkfL1ADXgtEGurAHZu4wC7Symg6UYeekpWOdBX39sX+pJ9FAOLbzsu5XzEG03Nir0Ytxfw0QZfZynoo9S1KRdJYTzm8JtbKWe0dwSsHsO0XKcMQGRBcWPXJbTRtVf8jclMowdp4GjUlnZYh2pHjTV1qinuHhfp556jd/iwrQ1qBUvcddP11evjazRSnQORylQ96k2C6mbHiCsOBdno33g9HM5hIq3WxPKLvXg5LoIXTeFyy9n1qVy1WlxkZNqvjTrB0hJ7hLMAQlRmia7e/UlsSVBPB+pHmkr+IF9xb/3qmj9QsI1NDNG915rVeTtSWFAA95dFJ6KrOU0pi9l4WzHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fpO3rOaqVxcGAp/3QIRcjeEKB+AClCoqo74U1QI+/GU=;
 b=F+ijgYUBNXhwuZEtfPxD/2Lcjmu2wK6B9qw9rA3sMxk+rioPpcjC8Gnn+DLJI3z8BMewG1UZRwQhLEV6Iv194MHF1yeZqtsNpvNUc5yDjvgeRV+1vhEHfSvjEr8stRX1yEUw6CBiWZJlSNiVQJCuPlA6EpOsDh5XNILwmabTbUOB4vop4OMSpJU55gf1ZRg1LBMM8RY2qWPt1ztKuCCRWJngTASnCXmpgLtr0DGny0aBjGAVk6NXZ8VEs9IR1ID1ai+PVpRH+08ZGy2P4XsQQguVBajAsL41JPuXhePsS9VS1tw6WjLaQyL20o0wBz62AlvchSxbQEgadJ+JRgYkGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fpO3rOaqVxcGAp/3QIRcjeEKB+AClCoqo74U1QI+/GU=;
 b=hwz/AHWfZXwZZSEQswfwaneonlIJ/YHLgUwvT4Kjn16GtxKEcsfmEpn9DDmDzHmQK6i6OC0vP9cA70u4vBqHm8XG45PKqcxYZ8Y0M8CrtfNl2tF6Z9SNx6r/OE0HWh2cxQTq5CSYw2NRS3VKDpHNeGpx5gDVvIvm4vsxjxGeVh0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CH3PR12MB504406.namprd12.prod.outlook.com
 (2603:10b6:610:34b::7) by SA1PR12MB6948.namprd12.prod.outlook.com
 (2603:10b6:806:24f::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Mon, 28 Dec
 2026 11:38:35 +0000
Received: from CH3PR12MB504406.namprd12.prod.outlook.com
 ([fe80::570c:1c4d:5cd:97f7]) by CH3PR12MB504406.namprd12.prod.outlook.com
 ([fe80::570c:1c4d:5cd:97f7%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 11:38:35 +0000
Message-ID: <986241af-eacb-4fd7-a556-b15308a239b6@amd.com>
Date: Mon, 28 Dec 2026 19:38:28 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdkfd: Fix dqm deadlock in clean_process_queues_cpsch
To: amd-gfx@lists.freedesktop.org
Cc: Gang.Ba@amd.com, jay.cornwall@amd.com
References: <20261228064550.3078996-1-amber.lin@amd.com>
Content-Language: en-US
From: "Lin, Amber" <amber.lin@amd.com>
In-Reply-To: <20261228064550.3078996-1-amber.lin@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TP0P295CA0032.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:4::20) To CH3PR12MB504406.namprd12.prod.outlook.com
 (2603:10b6:610:34b::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR12MB504406:EE_|SA1PR12MB6948:EE_
X-MS-Office365-Filtering-Correlation-Id: 93472ca3-9899-4a43-6366-08df64d71b65
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261022075727099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: fNcJcNJEVB25M4xusaLmkZEx3XJbMOY/lOxCeNXx0OiUFMefxc4mvFXzxjhC1xS3/unc44nd85gdz7KKruLDll+ulqcltpZ7pkt4pKd/i32bsaVjkjwgW44YNPyRjeiGvjd8BRIzsjUx8JWBEvVw9DE7odADaTlkxjdV0izk3Jxoh5Yid72f7pkszIpV200m99ilTQqT1ZmnMpSiW2f5NeJg3akbVhjyBojcbqbQvphWl8FNDNX06wl9EFkDlCczWILvrCtmqNvniwIB/gSdQymY6H3zdfu5irzg3X0FjN4hiFowoak/JNFz4LIvHZzI1y+Rvy0NnxKy39nw1vfMP0fN1P/jHbO+0G0imI4ZEgCCJ1iq+IbBA4Tbn8zJz5aEd4ZDUxiECKQwg0wmS/T+uBiXB9aucI7BNR9EGprtI+1Hj54weN5EJvmpe+fb3Vua/Nzqva2wFacDVcMeNnKdruYZ9TCdthEvBwvovzgTgHnSH83o2rx0gxZANP94orQhO8GZRBpT5udr8xpeXvpM+eSWUrAZIqMeSDedFTJjnLKN12bLg1L271vU7A1a9vcpjJNrAUulmuFrZfMP1Qg/N2A2+TQ+lH7LLxJCr8c9Y8CAtPM+KLippsFHegv8M3X3Juqjs5G3aL5qo7F5Yu+vHE9nCHgYDA5bpRrtvEdBpFY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR12MB504406.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UkdBcnBJUUxFS2N2QldaeGdIVzFPSzVhYmxPQXJvY0VFanc2YzZ3YTY4c2Jn?=
 =?utf-8?B?a0hJVEo1QWxyNC9VdGtpa1RINjZQUTFKby9YZzd3aVFvaFBjSGwwVTZpZDIw?=
 =?utf-8?B?SWwzMzFYMThUWjhYcjFGL3BjcWZjTXFZbHBOcHBteXZ0bUprRFBNNkVlbXNr?=
 =?utf-8?B?ejFOeW5IbmlBSWNTS0pYSmRtQTlRVzdIMzU0U3diMkpNY0VxUW9jMW85N0cz?=
 =?utf-8?B?dUZlT2RjWW90dlRCaTlFelR5Q3J1aFVlazVsaWswLzJvREljOEhnWndkalpJ?=
 =?utf-8?B?RGtwelFFVFVrYTA0OVgySFdwS1ZrUHhveDcxSFhGNTFtUFBiTjhNTjVZV2xi?=
 =?utf-8?B?ZGVnSy9NS2lOaVlvKzZDVkFOOVJYOE1OaWFZQTlvd3B3a0tac2FjZ094SUNu?=
 =?utf-8?B?Zi9UNlZXMmIyM2ZPRDJZSmVyeVJlMjQrSXd2eWRUNWRxWkplZ2pxWXNibGRK?=
 =?utf-8?B?V0QwVElsd0RUNW5RaHR0WEVvYzc4eDQ5bjJUeDEvL2ZwOE9mU29EUU5odlBa?=
 =?utf-8?B?TStQYi90N1dqaEhDZDdJMEplMVA4d2QzZUF0UitKK3hIWFlRT1lNMlJxd3Mw?=
 =?utf-8?B?amNNZDdaa0ovTW1lV0NiNHNicnlqRGxDazVKNmNXczFvY3pSVFo4ait3T1h3?=
 =?utf-8?B?d1NqbjJQOVRjU0Q0NkMzbVZjbUJhcmJ2bFgwVHFhaWlCdmNVcGFaMmVGMy8x?=
 =?utf-8?B?UjlVdzNoV2VnSGR1UURPOVpSTGQ0MzNoUEFGQU5YRTZDL0E1UG9nR1phWjdV?=
 =?utf-8?B?dktieUtsRTBBOEk2dCtqUWxhdUk0cFdMa01Id0tMUVJCTy9QaEpxcXBoK3NZ?=
 =?utf-8?B?d2pZclhJTnNSdloyV0xIeWdOaVE3dEJEaXZiYi9aL2VDWW9KWHB5aXBBclM4?=
 =?utf-8?B?Q09FS21GK2Jxcll6VTZQRjRsZkxZVlhDTjJSc3B3dWlPY0Rhc2lDR3NpZ2Nj?=
 =?utf-8?B?VGI1RVBlSFBvSFVlUXpraEdTTmhFczhMMlNzb0kzejhwOU8vR0dSL1JLTVNR?=
 =?utf-8?B?MmFYbGJ0YnhoZ3prbG03dUpGV2VEdmx3NkI2SSsrVWh2dGtSUEw4aElCbFAy?=
 =?utf-8?B?RDBveUs5c3U3Q3dKaU11b3RCczh5RmZCdjE5VEtEOC9XcTZYdTc0RDgrcVV0?=
 =?utf-8?B?enhTY0xMQTU2WHNhUFNZZndjRUhDV1lJM2xSR2VSRUxWclhBcFVvdGQrYzZQ?=
 =?utf-8?B?QkNLOG5QRVRnQXdYL2xLZnBINW1ISWJFK3dKcWJ4ekhXMGdMalRDTmt6c3Nh?=
 =?utf-8?B?bHp0eFF0ODAyL0EvbHptRXFpSG56N3VNZ2lIaU94SXF4Wjd5ektwNUtUTm5y?=
 =?utf-8?B?bGxia05EUm5JNWgzWTJYanUzaWpmRmVSQUdkRk1XUzV6TWNwVWZPbDBhVXll?=
 =?utf-8?B?dXJ2Z1ZNNG5BbFhFOU51YXBmV3RhRzlLRk5leWpLbmI5V2ZlNlZMSlA0Wktk?=
 =?utf-8?B?a00rT3JQS0cwbzc0OURuaGR6Znk0c08wWHd6VldLVHNYZHJMTnRxdUVXWFh5?=
 =?utf-8?B?bjMwY0FkSkpHTTk3T2tQVThFdSsrcmVZcmlWTVNYckdDTjdkQkxtWGYxUlZM?=
 =?utf-8?B?eE5odXJhMGpCV2xib0tGM3hJSWVCZ0ltbzFhYkNWTFIwOE1HSlRuYXlwakVJ?=
 =?utf-8?B?WW1qZEw4WnNkbzVFM1hXcmlIR21jV2YvdmVxc3VOdlNQM2ZFQnp1cmtIVTJW?=
 =?utf-8?B?aDduZ2c1OXBYKzBhMGlic1JDNmFFbG1HQUdRYkNqTjJCU1F0azFWc1BTL1JZ?=
 =?utf-8?B?VGNBdzRVWkpyZmdIUThwL3JCRjhGNk05bUJrbjBGVVh3V0RIbFZwZ09OSUdR?=
 =?utf-8?B?V0xZZ2JESjVWZzlqWFUvbE5hYXFZS05DK3BsY3hDd2dHZjJUMVRIbHVBNnRn?=
 =?utf-8?B?SURFYVFTSEtSc1p4L0pKUE1jUTJDTjIyV2lDb3N2L2RUdzUxOVRZOElGTVJV?=
 =?utf-8?B?SzVkYzg1WnlSbUlwK21TUUprUUkxNE11dDIxNWtxc3lEelFpT1R3TktWaldm?=
 =?utf-8?B?TzFlMWpvcm5ybHN2UzNINDZ5eFEzbUVIcHFwT2wrdUFlcERZR3I5VVpJWnVL?=
 =?utf-8?B?WDYzRWxydjl3YW81VEt6OTFPL2wwOXorajJ6NHIxWldpcGx2YXo3SXU1TUpy?=
 =?utf-8?B?TDhSVm5qREVycHZKSXRqcklaVXpscmRCcjFkejVPbkdyOE1mc2N1eG5IODR5?=
 =?utf-8?B?L1FVY3o4blltUktpd3JsbTRjN1R2YWtHTTFMME82eXVSQmlQbXhZWXZETnhZ?=
 =?utf-8?B?eHo4Zjh5OVNlM2xRaGtZbE5ESFErR3lOdUdXVGlPVUNXT29GcVpHcHhuYWRy?=
 =?utf-8?Q?EXsdBu7E+eduI7wKdg?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 93472ca3-9899-4a43-6366-08df64d71b65
X-MS-Exchange-CrossTenant-AuthSource: CH3PR12MB504406.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 11:38:35.1304 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IbxqYmUeIsyaTLNv79Tfbxa+VMdnC5vgJIAgkTCTc9j8N2hytFiY/u9pttvkm0u7
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6948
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Please ignore this patch.

Amber

On 12/28/2026 2:45 PM, Amber Lin wrote:
> clean_process_queues_cpsch() holds the KFD dqm lock while calling
> hqd_gfx_clean_fault(). On GFX9 hqd_gfx_clean_fault() runs the cleaner
> shader through amdgpu_job_submit_direct() on the GFX ring. With enforce
> isolation enabled, this GFX process needs to stop KFD process via
> kgd2kfd_stop_sched() -> halt_cpsch(), which takes the same KFD dqm lock.
> The KFD IH interrupt_wq worker then blocks forever on its own lock shown
> in following stack dump:
>
>    mutex_lock
>    halt_cpsch                    <- need to take dqm lock
>    kgd2kfd_stop_sched
>    amdgpu_amdkfd_stop_sched
>    amdgpu_gfx_kfd_sch_ctrl
>    amdgpu_gfx_enforce_isolation_ring_begin_use
>    amdgpu_ring_alloc
>    amdgpu_ib_schedule
>    amdgpu_job_submit_direct
>    gfx_v9_4_2_run_shader
>    gfx_v9_fault_cleaner
>    kgd_gfx_v9_clean_fault
>    clean_process_queues_cpsch     <- already holds dqm lock
>    event_interrupt_wq_v9
>
> Drop the KFD dqm lock around hqd_gfx_clean_fault() when enforce isolation
> is enabled. The dynamic queues have already been unmapped at that point,
> the faulting process' queues are marked evicted/inactive, and
> map_queues_cpsch() skips mapping if the scheduler was halted in the
> meantime (sched_halt).
>
> Fixes: a6332b847187 ("drm/amdkfd: Fix TCP XNACK scoreboard reset race")
>
> Signed-off-by: Amber Lin <amber.lin@amd.com>
> ---
>   .../drm/amd/amdkfd/kfd_device_queue_manager.c   | 17 ++++++++++++++++-
>   1 file changed, 16 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> index b1c1a806deac..d01cefc8012e 100644
> --- a/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> +++ b/drivers/gpu/drm/amd/amdkfd/kfd_device_queue_manager.c
> @@ -1693,7 +1693,22 @@ static int clean_process_queues_cpsch(struct device_queue_manager *dqm,
>   			    false);
>   
>   	if (!retval) {
> -		dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
> +		/* The fault cleaner runs a shader through a direct IB submission
> +		 * on the GFX ring. With enforce isolation enabled (
> +		 * adev->gfx.enable_cleaner_shader = true), the ring's begin_use
> +		 * handler stops the KFD scheduler, which ends up in halt_cpsch()
> +		 * and takes the (non-recursive) DQM lock. Holding the lock here
> +		 * would deadlock against ourselves, so drop it while the shader
> +		 * runs. Meanwhile, with enforce isolation enabled, only one process
> +		 * can run, which is gfx, so it's safe to drop the dqm lock until
> +		 * hqd_gfx_clean_fault finishes.
> +		 */
> +		if (dqm->dev->adev->gfx.enable_cleaner_shader) {
> +			dqm_unlock(dqm);
> +			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
> +			dqm_lock(dqm);
> +		} else
> +			dqm->dev->kfd2kgd->hqd_gfx_clean_fault(dqm->dev->adev);
>   		retval = map_queues_cpsch(dqm);
>   	}
>   	up_read(&dqm->dev->adev->reset_domain->sem);
