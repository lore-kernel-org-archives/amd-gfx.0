Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA46606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 12:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=th0YgEfE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A178E112838;
	Wed, 16 Dec 2026 12:22:44 +0000 (UTC)
Received: from CO1PR03CU002.outbound.protection.outlook.com
 (mail-westus2azon11010026.outbound.protection.outlook.com [52.101.46.26])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F419C112828
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 12:22:37 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y9HJ1Qi+ko1kOnR1rOfKSGOjOWqUm2gopMhqElsejb91r6j5gT2XGncSEMx3hUO5f1ElZ/I74zrHxfyJQoEwMYi1zjqM8weohxCXU6pAkQW+F1i73/4IKbxIPn5jFWkUgRpq302/qZ1mLlC17zFhDYi7l2G/yZLNJN+zWDDDQjIe+GTWNfU12BzpNCYWd5pWwGDjMwZNXWs/WQbhfGPRjcbmEuiLxbANmsXHS+EEQDph6Oq8W6M+Wf5/wisS2oarGjuKlMnN5eb7cQb0vB+Kicp8DTE1e1oMNkZkMjlHDw+1/GFpYV+0ZWZzyLGMlUgJ78iEg8GuViA3JImutirZQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rdCEUU0hAft0qGy0cVMJA1h9SWqj2tpC/2cE5rn+Q40=;
 b=qSd1z54r0tXdxvIpE/+sOSrbuNIacZc8HL+D0623mDJ0KlIQgiVpw8FX3OxEcumdIZO2Sv0EVQ+OuD6/ApS9Kx1lRmZLodF0cWOjjxnO8PUQL4U709Sr4nE9SpbKKzQWyK8mZCA0ts3OxJRSdK7tN5D6ylQ6ZpL4oLg70doIiwe2NUUBaCxF3oJEsK32aW9LqQmoWg7G8c3g8qrwXtVBvrGJ5VG1eG4+oZNokXuACsM+LPDyqj4uQANCaUr9ZjEg6Uxu5jEeIwP+q+ifqjsCC8FzsKoehjh++XrbhgtXIObc9wIbuI6c+waCeN5Oip0FYEoZEoz4242fEV/hsys4kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rdCEUU0hAft0qGy0cVMJA1h9SWqj2tpC/2cE5rn+Q40=;
 b=th0YgEfE4rigXG1/e1/UBtMEGsoWTXQhFW2kiVmhySm/APXI6kMifOtaeK0KFV6dAwbEi44cLQ2oTV+MEudulOOFPaCrnNuJrbitAYpG4X9RaUpvY0QLPnpDEg2efFDeQh6g0iAs6o7Mab71CYBzwyRixeViI56dtKvGrZQigUM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by DS0PR12MB9446.namprd12.prod.outlook.com (2603:10b6:8:192::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 12:22:33 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Wed, 16 Dec 2026
 12:22:32 +0000
Message-ID: <b3b322fc-e753-412a-b576-99894e3412fb@amd.com>
Date: Wed, 16 Dec 2026 13:22:29 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/14] drm/amdgpu/userq: add a helper to signal the
 fences of a queue up to a point
To: Jesse Zhang <Jesse.Zhang@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Alexander.Deucher@amd.com, timur.kristof@gmail.com, lijo.lazar@amd.com,
 mnovales@amd.com
References: <20261216081405.1981029-1-Jesse.Zhang@amd.com>
 <20261216081405.1981029-7-Jesse.Zhang@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261216081405.1981029-7-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BL1PR13CA0374.namprd13.prod.outlook.com
 (2603:10b6:208:2c0::19) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|DS0PR12MB9446:EE_
X-MS-Office365-Filtering-Correlation-Id: c3484f7a-ccdc-4e44-48c5-08df5b6f425e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261009223027099003|261026140227099003|261102123227099003|261028144727099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: Xo0Lmh1Ev0PEKuiQYyV/iFxk/6OQ5xR9qCjvY8PPW/JUu4wfTH7WQRE+u8tVlLQaq0Z38ncaAEc2GrqWfDHYroTMtjHfljAepUHQ9Zbx0O6MpXkPn196OAzYqsk+YVNQ6/MuJV2knPR0KMGvDx0Q+aF6cSBVlktvpRatpL+jziCG21WoTCEnDTGozt73IVvLqzyg0A9vIAltSLALZWjCa4Cul5Ho5G5xyNMBjU2Eey7uInltjocWoDQY5+7GsNYNWoiZb6oesaxV1aQxxZvUmJpigZWfOfH1EoDBRdmUvivCRPFk9e+O54byW1K3hZYyFYQWwJNK9WOoROZwjCkSJD/xEcEN5wsNuEorzWAjGzpQtIeLJy8+GKoCTiq4PNzbLN/SmJli1Ir6bV+hGRS9j4QQFX5ktzu8m9f9Hwi2ieuT3Qf2baSy1plKxuH9iyTjlRk+tNebS17U4QpC9MTxHNXTCJbdqpcY4iYIqVb6/gPSgof0J35TfkLO+LpV6qXRdFWCB3ejNcTlQ6D7rByCazyR+eNYKkd/0FHlif4JrPnIfHX4a18yAQUTEqdFRF5bYV4q4E8GKfILtpel72KE1lGaKAm3t+EVZoZXhCk7KKY0DP6UUi52STrldOgZ9MEcg+f+CJY/swClVxUQInRdLpYp+kIo0QVN4iNPWMOzq+M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261026140227099003)(261102123227099003)(261028144727099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDc0cUhGaWVYL0Y4MlZLRjVBRnhncmpiM1ZjU2xXQkI1Rk9EbWlaY3NiNGQv?=
 =?utf-8?B?VU9tZ1RtaVpKTE8xN0FISFpjczBPZUdCWWMva2lKcEhubTBnWUhPemV6S2Ew?=
 =?utf-8?B?eC9QcVVCakh5aTRsWEhiOXhBa1JSUGNkRGVNVlAzWXJZeGp2S0JFSjRwcEl5?=
 =?utf-8?B?cWtGQnc2QS9OOHNBWDJKaU5PVFVLVXZlVEdIeG9XQzByQWM5N3VCTmRCdDE4?=
 =?utf-8?B?bjc2Z3M1NlplNElUSHgrTk1jVTM4MFJScEZJRVdkTUZMS01oSDFvOHh3cHlh?=
 =?utf-8?B?eFhnMEpMVGtMaGNKWWhmVk1zdFpaYlhRdXhpVHRDZzlOOTJyek4zZGwvcWRN?=
 =?utf-8?B?M0JvZnBQZmtmVkg0aDhRTklxcHBGRm9VTzZ2czdyQ3JBbzcrMm50bDU1K0xp?=
 =?utf-8?B?cEVRTW9IZCs1dlpVQitBVENWSlFKdHRIUlVheE4ySDBmNGQ4dS9kSUFLWExZ?=
 =?utf-8?B?b3FFWHIvekhwOS81blNnUC9jYk5BaFNQcFFNdEFaTjdpYVYwZjRPeFFwN1h0?=
 =?utf-8?B?dGJ3SmhWZktzU1p4YzZGK3YzQ1FJTFFQR25Uc21Ca3l2RGVNVDFxSEhkMW50?=
 =?utf-8?B?THN5MGgvaFpNQUxZMGtCbWFnNE5VM1p5V3RCeVpLRUdYaDdtWTYzMHhIcGsr?=
 =?utf-8?B?MHp2bTVja3NJWlRWOWVDOUx4NXFQbnR1VHYzbFFpbDd0T2RKanlNM0VxcHpR?=
 =?utf-8?B?WlFSOFYxQmUzMEpOVGhMOWpvM0h1UmZHY09CQ0lnZFBrVGNlcy8rOUpKTmJv?=
 =?utf-8?B?ZUY0cTFDc2tEdzd4VzF1a2hTbjVDeCs0Nk1rVjlKWCthaVlWbEIvUlpaZU5B?=
 =?utf-8?B?aDJQWU5oMndBcXIxMTFVQk40Z2ZxVlppZ3c4WnRPZnN2cGNHcFBRWXk0ZmIy?=
 =?utf-8?B?dmVJUEt5cDZYRGNMOWtvREpTN3ZEa2hHRjBDMEtsWTV6MzlpY0NOUFVxd3F2?=
 =?utf-8?B?cDkzNm9XQ3k2N2lqSU5QcWhSeDIxUGpNT3dlUUwwamw0S3k5OGhxeExEdlZy?=
 =?utf-8?B?bXRoczRrbExPcXk5T1kzWEZJOUZpUDVFUHJaQWcwaXFVeHA1cnpnOWptUXRI?=
 =?utf-8?B?dmpOWk1rVk9KZUphcGtyUGZnS2hRODM1K3d0dW5yelBXN1lIaFVBaGNkVkov?=
 =?utf-8?B?ZUltUUdyZXJ5d0E5eGxjdUZrOGVVeGhsdG5MMi9oUklQVFV5L1RQNVFJQkNx?=
 =?utf-8?B?b3Q0RXJ4U3BJK1VtWFZBTjJMaVFyQUlvalFPUjNnQ2lhZEJ2UkVuUnNCNUVn?=
 =?utf-8?B?SEZoZGJHUXdMYXViY0JDLzZ5YnNicTdBUVhLWWtYbkFEZnlVazM0eFJqTTds?=
 =?utf-8?B?TEpPeXRUMVExT25kWHZpSjBFWmtzUzMvUG9uREdySWRaRGY5aHptVlZRQ2VP?=
 =?utf-8?B?OFRwQ3Q2R1NIWTZYMW9iZ3B0SGk0bkpMVS93clJ4ZnFoOHRlR1lWZFJrOFk3?=
 =?utf-8?B?Y2ZoZzNPejBBaG4vais2WkpwanhJVGZ2NUo3RDhpcDhMZFJzZzM0NFYxVWhW?=
 =?utf-8?B?c3U2TW5LUVNFZFMyOU5vZ01HL3ZTYy9JRGZRbXhaSGRrWVV0elcwNmVDeSt4?=
 =?utf-8?B?V3haWm94YTdmRmU3UWRBNWplME5ZNDJ4b0NJV3F5TVRhZWRIakdqeFpPMGpJ?=
 =?utf-8?B?Q1dEWk92Y1VhRlRNdGRkdVltOExhMzJEakdheGJGcW5qY2NkV0Q0VlhrM3lx?=
 =?utf-8?B?RHFCSnBxbXN0Q05QNFI3LzlFYXF6cXhKREFRVFM2dnZRREo0NWhIanVlZWxq?=
 =?utf-8?B?c1pRdTgzbTdRZFNDOVl4blNxL3RnbHhtOFc3VWdqNVRtNTFsQStnWnpuYm1n?=
 =?utf-8?B?RElHUUxXNHVpSjdmRHFrWi9hQmM4NmZvWGxTSUozVGYwM1UvWmxUM3hLTC9y?=
 =?utf-8?B?QkJIYU91ekNSTURnTlYvZGhueFlGdHdnOXNNMWFCNnlJbC90SnBPcS9MaTRr?=
 =?utf-8?B?S1lBVzdUR0lxYVBNdy8xM2R6c3lUUG0zNnN3M0h3U09OWWI0eGg5ZGVnSzV0?=
 =?utf-8?B?eG5XZURpNGVaOFhQNUxkbGYrcWtTb21MTFl1UU5JV0FRV0VEUVVOc25ONTlC?=
 =?utf-8?B?dmNCa25wQlo2RDVJZlVDbWRnS0tRT0R3NW9RWm96R1cyc3dkYjd4Nm9tN0lZ?=
 =?utf-8?B?b0dhUVI2d1p2T21zRzhrZExya1pTem1LNkkwcVQrK3dxYlpCOU5ETUdGM0Vi?=
 =?utf-8?B?K25aSWZuUVF2K1ZocUlzRUZoQUs1VGczdlpWNklHZWV3ZFE2d3VYbVQ2eTUw?=
 =?utf-8?B?THhHdXhNQW1HY0xmN09RMlVSUEVPcklSandSVnAzYlJiRmx2UHRpeHA0d0li?=
 =?utf-8?Q?RcikkTQxkvP+GFvegd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c3484f7a-ccdc-4e44-48c5-08df5b6f425e
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:22:32.7179 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +fW/lB8klWIza6Kp4bTxo6/Mzn5AjfIQI5PrgHvnLmGLI+EnKMpRl6F32AsXgFJ6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB9446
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 09:13, Jesse Zhang wrote:
> The fence value of a user queue is the write pointer of the queue when
> the work was submitted. amdgpu_userq_fence_driver_force_completion()
> signals all the fences of a queue, as after a reset that dropped all its
> work.
> 
> Add amdgpu_userq_fence_driver_force_completion_with_seqno(), which only
> signals the fences of the work up to a write pointer, with an error, for
> a reset that drops only part of the work of a queue: the work submitted
> after that write pointer still runs.

No work on an userqueue should ever run after a reset has canceled previous work.

If userspace wants to keep using an userqueue it needs to create a new one.

So clear NAK to that patch here.

Regards,
Christian.

> 
> Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> ---
>  .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.c   | 31 +++++++++++++++++++
>  .../gpu/drm/amd/amdgpu/amdgpu_userq_fence.h   |  2 ++
>  2 files changed, 33 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> index dd976a50e053..d20dce32168b 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.c
> @@ -460,6 +460,37 @@ amdgpu_userq_fence_driver_force_completion(struct amdgpu_usermode_queue *userq)
>  	}
>  }
>  
> +/*
> + * Signal the fences of @userq with a seqno up to @seqno with -ECANCELED, eg.
> + * when a reset dropped the work that would have signaled them.
> + */
> +void
> +amdgpu_userq_fence_driver_force_completion_with_seqno(struct amdgpu_usermode_queue *userq,
> +						      u64 seqno)
> +{
> +	struct amdgpu_userq_fence_driver *fence_drv = userq->fence_drv;
> +	struct amdgpu_userq_fence *fence;
> +	unsigned long flags;
> +
> +	if (!fence_drv)
> +		return;
> +
> +	spin_lock_irqsave(&fence_drv->fence_list_lock, flags);
> +	list_for_each_entry(fence, &fence_drv->fences, link) {
> +		if (fence->base.seqno > seqno)
> +			break;
> +		spin_lock(dma_fence_spinlock(&fence->base));
> +		if (!dma_fence_is_signaled_locked(&fence->base))
> +			dma_fence_set_error(&fence->base, -ECANCELED);
> +		spin_unlock(dma_fence_spinlock(&fence->base));
> +	}
> +	if (amdgpu_userq_fence_read(fence_drv) < seqno)
> +		amdgpu_userq_fence_write(fence_drv, seqno);
> +	spin_unlock_irqrestore(&fence_drv->fence_list_lock, flags);
> +
> +	amdgpu_userq_fence_driver_process(fence_drv);
> +}
> +
>  int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
>  			      struct drm_file *filp)
>  {
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
> index 0bd51616cef1..0407c8c2575f 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_userq_fence.h
> @@ -65,6 +65,8 @@ int amdgpu_userq_fence_driver_alloc(struct amdgpu_device *adev,
>  void amdgpu_userq_fence_driver_free(struct amdgpu_usermode_queue *userq);
>  int amdgpu_userq_fence_driver_process(struct amdgpu_userq_fence_driver *fence_drv);
>  void amdgpu_userq_fence_driver_force_completion(struct amdgpu_usermode_queue *userq);
> +void amdgpu_userq_fence_driver_force_completion_with_seqno(struct amdgpu_usermode_queue *userq,
> +							   u64 seqno);
>  void amdgpu_userq_fence_driver_destroy(struct kref *ref);
>  int amdgpu_userq_signal_ioctl(struct drm_device *dev, void *data,
>  			      struct drm_file *filp);

