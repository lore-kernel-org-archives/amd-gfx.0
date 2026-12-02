Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3826B606A329
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 12:20:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FskppX9z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C968210E350;
	Wed,  2 Dec 2026 12:20:13 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013048.outbound.protection.outlook.com
 [40.107.201.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C9D010E350
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 12:20:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=camPzb28DPelMJos6HNVMzt6nlFk0UOAPzrZiC3fpT9IzLiFbDXfS0+WuE9ugluHmv1hgMliVHfN9IH8e0qgIZEm1zVGA2vwpNe5bcuCK9t9lv63I/k5PbPFGMxCOI2mwuMVzdde3REfVezLEjR+zL8SAo2WuQ9u/RMjxJ52T1lBt0tm/6nxEs0CXu1qyW4fGfyv/dQ1Gaw8/fXDRrx8sGy/fRDrUf7cwKIODEwwvLPoQ7KkSZ6eDIPXLlCLZnCVnS1Q9m7G6k5gdWaqQ94/1/C2VPuney5fClln3C6jkqzFmkRo4GTMMWmUIxJ0hg0k68x5DYjyaKgo1J2GXv0APA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2bVTf5ss30jz6vGUyjPAQfFzC6CIKvvD5kQm/IBbBbw=;
 b=f/1Z7fNbK8uOzdsxA0ASiGrhJDLRFoV8FwplsFBa50M/gICHBI5h1MQNbff6GnE3coNcZngfSPAmjDp3PDXEY6BgzKfbE7Si90hBhKTWmktz57werBKELuGx7N6jroCzYnENhhW19zoVi8MpNBpVoZvMvmBPUrCdxzGc95HMvkh9xryydS+RYW2hC8Lh9lEYAZv81Hq+KJlCM/kQpAbwO6bsBz0hVn9aoYHQtXoKuY5Xre579ncPjW8dZU7zGPBl/VA8ptiDi6guZwKV4IheR1nOvzL0gVsEBfzmZnwNuHYn/V2hmq4mZpB5Od5spvYZaZDYxlUhOv7pmgYHnqZLcw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2bVTf5ss30jz6vGUyjPAQfFzC6CIKvvD5kQm/IBbBbw=;
 b=FskppX9z3pcxE1z/vVqlBf+yhQuqyfvUwbp3kjVwSPGgSIPxYuNG03kcN/T1qm7ZJbt/mdiVI5VTB67Es6ZCPdw65jzScBzGULsUoJVIH0WVY5to37P6dlQs+kwclhAJAGRz7Y+HzcgaOu5stTTXjjsgrPms2cSNUGBkYjsu36I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CY5PR12MB6204.namprd12.prod.outlook.com (2603:10b6:930:23::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 12:20:01 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 12:20:01 +0000
Message-ID: <1bddf799-83f5-4752-9569-70ca2d8eacf5@amd.com>
Date: Wed, 2 Dec 2026 13:19:57 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 11/14] drm/amdgpu: Clear PASID ownership before event
 manager teardown
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
References: <20261202095013.4175988-1-Jesse.Zhang@amd.com>
 <20261202095013.4175988-12-Jesse.Zhang@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261202095013.4175988-12-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0126.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b9::7) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CY5PR12MB6204:EE_
X-MS-Office365-Filtering-Correlation-Id: 94417ef5-9d34-4c99-f6d7-08df506e966d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: HBKd22oOPmTSUzKkPRdda5lQsz883+S/Ywl+/I6l9aE8eUzOrRYGUIEM5a3xeVrYzHGsbvydx/30ipdNrwGjZmmV2CoWYWfvKx4a4Ip6NCAE8d24Rm1LCULSGImQ03pPrfE9Uj0I9Pmgzcz4cykWpeGossOOcK2qZ2aZFPEoGKy/Dc7/o29iu3R7W9fTvYFE0vPe9P8v2xSTJr1tsBPFE1VwiugerwDT+EoEAVax/sxNSgLC8p3IYI7sizoDrpH5ytncSR+rqcG1pNhiW9biOOSFerKgaogHGBUOidzFKfiP3plqGl4NSodAsjqCDVvfQQc44iy0PGno6xN69CuzMGRfo7yQxmbt4095/jIy2tmf3m1C50qXtvdVH2dshiwid2r5FD9minpgHZLhEHgmN3URhs3cp7iQhdrkhzROgb3zF/7k594npXRlDySrvX4A47Rk3WUyXGzYbnACwoGOHNW1dT8kWLIDOpuT3ka0pPVrU7wcXAs3nx+S/Z9uu480Hw/cS+BrsDPkwYAOdHanj0jRmOXh5wz4yOnB2cT5lHKVkagDxNErvL8uDnSH0SOQiDk5W8cHfSim6vy6abey+myn9b5w3czcrR0VPFk4VM4qPbLlLhsntrASJ95XI4c7PRWYycLzQ2t4x7R3jnUHObEinK6E6Pik0aGRoYY0sfY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?blI0R3RaOWpOQVlHL3dhc3FQb1AwNkFFQ1g2Zyt4TnhoRHE5emRFM1NwVTJB?=
 =?utf-8?B?RTE5QWpvVFB1UGZZYUhUdTZDeFZyWTJrQUhMVFE1T1A3NmQyTmp0Wkx6SjZK?=
 =?utf-8?B?bW4wdVNNYjRtUVRCaGtISCt6ZzIvcEF0YUl1VmxyNjZNVVJFZjRwdkxsamcx?=
 =?utf-8?B?dDBSaE84YWxaUWlOemlHZlJtRVhyd2ZudjgwUG5PQTRZN0JDVEFGWk5OYisz?=
 =?utf-8?B?b3A0RVFwb3hEaXVCK0IzWllsZkhxaFpJd2RqeEl3d0RmYUwrdmliZTBNUUZN?=
 =?utf-8?B?WlJmY01RS0l3Slh4d3J4WVhheXVRNUJkVGd0MXJmOXE0RFVnaFZZTitIdzBR?=
 =?utf-8?B?Wkp3SHpicHg1cElQOVVLTkJza2RIMXRwYnVOSmNRRnR6eTNkaGZNcFE2M2J1?=
 =?utf-8?B?U1E5eWtmaE55TjduZEN0RkQ1SHNlUnhMZFdmNWdORDU3WE1GVGtkU2xKa2Ur?=
 =?utf-8?B?U1BLbGxyZmM4N3p4VE1ZLy96YUJmOHNkUlRpNThRdkUxaUxQQVBVNWR2NUsv?=
 =?utf-8?B?NGN4am9FMW84NzRoUGxOOXk5czkzTS9oRnBZcm5CTmRaK2tEWmZoSkdEMVpu?=
 =?utf-8?B?eVZzUWtBbEd5MVc5QXhvTTZUUndXM0h5Rzk0RFdWRWRpNXA5Y0ZEK0JMQnJt?=
 =?utf-8?B?ZkErbHJiaE0wV0hld2Z4OWx4WEdIMnZNdy93R1lQTVJBMkNHNTdjN3FCQkJ4?=
 =?utf-8?B?TWFxSlZQWk9oYnJ6R2N6aVZEQkVIQndGZFJxR0Z5bDJOaERndmh1Q09TR1p6?=
 =?utf-8?B?ODNLWnlwNXh4VFM3TDkwV0tvc0dQZmFlMXNjYVN5S1N6cjBiV0srKzZlSGx6?=
 =?utf-8?B?cVVGUUxnRStJUVhWamdHSEVRTlc0WWhrQ1FueHh1ZThtekdPbmwzRjl5eFNE?=
 =?utf-8?B?U3lkbkV5YzgyWHM0S2lrcE5ISittOTdLZEVXMmZqWnNYTmtmOGtLQ09yT2VE?=
 =?utf-8?B?TzZZRkk1SitsWGpIMkptZnloRFduOHF3SjJ0c3I0UENSQXRLUEtIeHJ4TGF0?=
 =?utf-8?B?UHA1Uk9OalM0Qm5HQVNoc2pqQlZXeVdJSm1RM0lPV0NtdWNCQThWMWZxUTRv?=
 =?utf-8?B?NUxGSHd2MEl4TVdBbVRUQlZqdlhUQUQwVENOQU1YMm5XNHhSWW5pdEFHb1Zw?=
 =?utf-8?B?Y1hHeFVJZXVNZnJSVmg1OGlCSlYwUFpHQ0hVNmtydFFZaWxPalhZNXNONjQx?=
 =?utf-8?B?VGdWc1RrQ1RCNHl2NEZpQ25xaW9vSzFqU1lGV2VXV0dtMDY2aGdEbUV3YUlv?=
 =?utf-8?B?NUpEbU1DTFRiLzFOdVhyRmlZOTJ3dGcya0kwRzQzK1FFMFQ1UjVlUEhJbVhn?=
 =?utf-8?B?MW05eWVQSldOSytubnliaG9uNDdCaEtMaXdpYWFnbE1aZlB5ajF1aFM2RHBn?=
 =?utf-8?B?L3A4Mm04SjlXWnRkcTdBUkZqMjQxUmgxS0l6RjBqRTZJRlpCellQWWpaNktT?=
 =?utf-8?B?b2JJN0VIcDV5dGpSL3cyVFU3SnlSa3FDL0Y1NTByNjczSE1EbFdYTjVOQ2sr?=
 =?utf-8?B?c25lUzVjb2pBUTNMQzJKQUZjMFNRbFhTZ0JsdWRNbHZjWnhaK0pBR1VxVVFZ?=
 =?utf-8?B?TFh3aW5FNUxPMCtsejF2cllTb1dGclpwTTIzTVVnbzhxKy9QVVBwUkV2RWxF?=
 =?utf-8?B?NWNDM1Zra1ZyN1dXY2MraTBhTUJjQlZxV29uS093aHFTWUZwN2tHS2U4NnJS?=
 =?utf-8?B?V0xKRG5wbTNHNHJJSnkyRFo4NjJ0amMwZ0JxWnZ1RzhwQVBFQWJBVTB4WXN4?=
 =?utf-8?B?K0tpam9WRGdVZXFhMk53bGFTVXdHUDBCMlJoV2FCclA2VUdVa3FveGxwRW1z?=
 =?utf-8?B?VTdqNDRCaTNrMi9VY3lWdzJvcHBua3JsZk9hbnN4OHg1TDJmOEJQTGRQeE0w?=
 =?utf-8?B?aCtMNFE1alRzUFNmU1RXUytSNFFMYW0wV3ZBRmRUSWRnd0lqeWp3Z2dOK0t0?=
 =?utf-8?B?SUN3cTRvVXVNR0RONjhycEx4QnZycytMckRReVBoUWZOZFgzbUYweDY4Tmxo?=
 =?utf-8?B?dFNhQjllUzB1WUxDZWZSdFF4N0lzaS9FOU10emk1eUVzV0xuREt5cmlITW43?=
 =?utf-8?B?V2Q2STlpUG9IOXc1QkJIMDZCN3hwcXBhZnNlV3RTcllHb0ZKVlFaYjJXQzRK?=
 =?utf-8?B?Z1ZPQTdPQUVKVkwzaGxLMDBHL3phc0xUc25QcVFES2FvWHU5bEZ3RFNRSHJz?=
 =?utf-8?B?QS91bDQ0dFNLbU1ralBDZFlyb0haSGZkTW9tYmN2N2VtdnQrd2NWUDlNYTJR?=
 =?utf-8?B?SUtuZDdBUlFEa2hqU0tXYkxreDBPRUpMN081Y3A4UHZmaDhaY1BWNmdZeUN3?=
 =?utf-8?Q?I++CgpRPwqTTuErlqx?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 94417ef5-9d34-4c99-f6d7-08df506e966d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 12:20:01.2757 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Hde1p0hfi+g1qe5he95rRtp3aQUtv3j3h9hii5knUPdVt9jiS6YQdRYeudFVva0J
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6204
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 10:48, Jesse Zhang wrote:
> From: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
> 
> Memory-fault notifications resolve fpriv through the PASID mapping.
> Postclose currently destroys the event managers before the delayed
> PASID free path clears that mapping.

Yeah clear NAK, that explanation is not correct at all.

The PASID is cleared as soon as the fpriv is destroyed, only the re-use is delayed.

Regards,
Christian.

> 
> Expose the existing owner-clear helper and call it before manager
> teardown. Its PASID lock synchronizes with active fault handlers and
> prevents subsequent lookups from reaching the closing file.
> 
> Preserve delayed PASID release and its fence-based reuse protection.
> 
> Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c | 8 ++++----
>  drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h | 1 +
>  drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 3 +++
>  3 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
> index 9c879ac68352..f35d47e1ea20 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.c
> @@ -112,11 +112,11 @@ static void amdgpu_pasid_free_cb(struct dma_fence *fence,
>   *
>   * Replace the stored owner with NULL while keeping the PASID allocated.
>   *
> - * This is used by the delayed PASID free path so that future PASID
> - * lookups cannot resolve a stale DRM file-private object while the PASID
> - * is still waiting for outstanding fences before being released.
> + * Serialize with PASID-locked users and prevent new lookups from
> + * finding the owner. Call before tearing down per-file event managers.
> + * The PASID remains allocated until the normal free path releases it.
>   */
> -static void amdgpu_pasid_clear_owner(u32 pasid)
> +void amdgpu_pasid_clear_owner(u32 pasid)
>  {
>  	unsigned long flags;
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
> index c134000eecfd..af9947e7e0e2 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ids.h
> @@ -117,6 +117,7 @@ struct amdgpu_fpriv *amdgpu_pasid_get_fpriv_locked(u32 pasid);
>  int amdgpu_pasid_drain_irq(struct amdgpu_device *adev, u32 pasid,
>  			   u32 *ih_fence, unsigned long timeout);
>  void amdgpu_pasid_drain_irq_done(u32 pasid);
> +void amdgpu_pasid_clear_owner(u32 pasid);
>  void amdgpu_pasid_free(u32 pasid);
>  void amdgpu_pasid_free_delayed(struct dma_resv *resv,
>  			       u32 pasid);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> index 6b950f58937e..874583b4b670 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -1828,6 +1828,9 @@ void amdgpu_driver_postclose_kms(struct drm_device *dev,
>  	if (!fpriv)
>  		return;
>  
> +	/* Stop PASID-based notifications before tearing down the managers. */
> +	amdgpu_pasid_clear_owner(fpriv->vm.pasid);
> +
>  	/* Drop eventfd subscriptions and pending wait-event records. */
>  	amdgpu_eventfd_mgr_fini(&fpriv->eventfd_mgr);
>  	amdgpu_wait_event_mgr_fini(&fpriv->wait_event_mgr);

