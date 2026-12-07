Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D17606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 17:32:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=l/6tgmtQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9C3E310E605;
	Mon,  7 Dec 2026 17:31:55 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011007.outbound.protection.outlook.com [52.101.57.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA4A910E1F8
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 17:31:49 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Are8dJMyCHj0lXyhelsFpyl18QGGbThoG8+moHiAljYTaLHpRTDoGF/91JKnZj5g5X404cY+vUDGVXPSRtr35JzJ3EVqS37SqRHwioHyCdIj0xUaZ7z3BsBDEbg/Mncp3fIAbL+Ws9zDPrs7FptBv312m+1e33psyBUUjS4ZA5zzNxwJbWonG2pYM8iitd9nwaHN9u63CgW4HHUIJocpZcBS+iAx8Y0HKtnkZVIl5qIvl49xG3HdTzbGxrt5TQ1GRdwD9bWhDQq/FsJDZXMbClhe0Bz/dGuou1dQ8vZd9flGmskuJkF0BnXQxGqTplMx/hDxfh3hIqWGK5FnVwtwAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gfU9WDfQi30wScYyoLOeqng8BKHUByI3WZj+LwfmRAk=;
 b=dJYriKFXkQTEJ8TWlDrFhNG6Jr5HBYWvsRddR2+w8WPWWGCMVJTln2Rox8gqEW/Wb/tjMb55bJNzQyFYqGZKix1QkAO+3q4wCV8B/Dmx1m5357Hfhv2oF8dqIhkX5HOKYY/SXHL3Mis5/i9iEn8aG7MGJCLN4mHHl6kFrMg3/xcz58Bv1sFLY+E8H4y48/WqC4zoI3Lg8uxjSRF3Ag9mirJwf+k8gslui1dMKzH+PyHA0L/ch0DBMVLkMTG3SacYHY2WYsk5eZ2WSc0gipzOTPkD4RYcS5XNmgc8sWpTLuSMedQ2+whspu8RdiPz56BGufQfCLUWX4FV0zpbcR0qsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gfU9WDfQi30wScYyoLOeqng8BKHUByI3WZj+LwfmRAk=;
 b=l/6tgmtQcsWVC+l++IIt9BuIo45tk/KoFtCmdCUNx+L4yA28NCXGnquxbeNYiiBRgCjzf+Xln5zZTFGUVHRNH9yMamScxIWpZvLb2Eqoq8PwSWx4snhyq/LaCG+3phYHOWw+mx2hSPpglzaWRNYtC7CuLom00Eu3POUk631iYCU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LV8SPRMB0063.namprd12.prod.outlook.com (2603:10b6:408:242::10)
 by SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 17:31:38 +0000
Received: from LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0]) by LV8SPRMB0063.namprd12.prod.outlook.com
 ([fe80::6cb:fff:7dc4:2fc0%4]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 17:31:35 +0000
Message-ID: <268a7694-5848-4fa1-a6a3-5ff0a0e2d65f@amd.com>
Date: Mon, 7 Dec 2026 12:31:33 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv3] drm/amdgpu: reject UALink imports from peers outside
 the vPod
To: Mukul Joshi <mukul.joshi@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Harish.Kasiviswanathan@amd.com, philip.yang@amd.com
References: <20261207165420.1108008-1-mukul.joshi@amd.com>
Content-Language: en-US
From: "Kuehling, Felix" <felix.kuehling@amd.com>
In-Reply-To: <20261207165420.1108008-1-mukul.joshi@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT3PR01CA0076.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:84::19) To LV8SPRMB0063.namprd12.prod.outlook.com
 (2603:10b6:408:242::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV8SPRMB0063:EE_|SN7PR12MB8131:EE_
X-MS-Office365-Filtering-Correlation-Id: 18f7b1e5-5984-4810-9517-08df5487f0ef
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|261009223027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261102130727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: +OxWEdLKVi9ZNPND0xd7Kx2SKDkiv+cH0JKW0hnIoc5NuWFtx7MTFsp87+5hc4Yo8HBj0XTZnPM17nefbrOFkP0Fk0B2GITuAoo9sJoVkz1W1rr9JZACpWKijcR/7pYxazhCj1OecCCZK7HXhiqkCIcYWr/HSwD/L37bu0LbKVz7stRN2FqJPNWBitxXXZP9ADrVU7zZPlgbolnXKYjC7BPPasRn07THJ2MaEeooMMY8ilfaR+8gwtYlGd9aIGG4oIPVBa+aHZWj3nBaibaPka1IMTNjxECnWSsAmYeUPR3K8S1nYpu2iCcF8RGSea1qwdMRKntcid8njvV3jtb8j2O1yLy10gIOFlctz74LmWHafJgUOwrRuDhKthNKQe46Ixu331ooS4LTDfu5UX2AiJi7iZ+s3/xj0LwBiIaoiU1Y3S4gyzBchVUSU/3eTyewN17gEMGXvgTWte/QuHWCdx064Q6UyYTB4Xe5rKf4L88oa9fOY/gvP9unHUN5u3zSgG5p1iMY2fUDIl49VaiectnXkOyRmTevfRj026UQqsLIQVpvzmqw0WzrXh3WqpQpEX14B+Ky4nLfkkerVgEiIs/1uOsLwaXVMUpxMMPgcEdQW5uab1tNgPbyxyFqN5sblYztecuyBv/9kd9wNapaiVAeM2vkf38Cwkj/ldHTmfc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV8SPRMB0063.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(261009223027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261102130727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QkRkT0ZYRWdjZDloblRmM1RqcUl0Z2J3MjcrQWtiQjRNZms3YjRCaDNNZ25S?=
 =?utf-8?B?TjVoY2NWaHQ4YkhQTFhYVWlyT0xVbU1GVkU5VVZ3V2pYNzNVTWdDeE0yT2gw?=
 =?utf-8?B?TGN0cHMyZmhrMkhLU0hWTXVWWmcwdlQ2Z3hxRE02aWdWR3piaUFhU0VXV3F1?=
 =?utf-8?B?S2tlQWFNbVBRdzRiMHpxM2NzT2g5R3Jxa0NKbnVIcjBReUFVeGNwNytXVE56?=
 =?utf-8?B?a2JnNkVJck1FS1RHcmZZZGJ6UTQrK0VUSkIrYjV5Ly9DaGNXU2tWS21abUpj?=
 =?utf-8?B?TjJ5Y2psTmxBVGdURFZ6Z09lR0FETml2c0t3bGtsQk5WNmtLNzJSZjRWSTlZ?=
 =?utf-8?B?YUJ0K3Ava1BGcnU4Q1ExcTkwYWQ4eW9vdmVydkhhOVBhR1k0ZURzQzhVaVpU?=
 =?utf-8?B?VUo1bDFsYmFLbG1rWHU1ZEtPMlpwaGZITVJkM3dGckRxejhUVE8zVHJrY0dm?=
 =?utf-8?B?SG0rT1huejlqRDJHYWYraUlheTBKNDArcE51aHNrdllXYUpUNkw4YzRkTVhE?=
 =?utf-8?B?TWRrOUZza3A3Wk02amRFK0lWbVZkRWY1RDc0UVhIZnU0Y3h0bkU5U0dhaitw?=
 =?utf-8?B?TFdwT3VJT1RSdDQ1bjVpQ09zd2tKMU9Fc2RsTUh2aUQxdHZ4ejdENlZ4THlv?=
 =?utf-8?B?aEwvMlVzKzEwa2VCOXpURVcydTEvMzZ3NUZObkRLek1Qb21xVjYyQ2hCM0wz?=
 =?utf-8?B?Qk9QMzNzSjFXTWlUQ0VZYjFFUUVtaWlhTjBkTmhaRUxIekJXUjhkUW9XSkNF?=
 =?utf-8?B?UnBad0RYOUgwdXQ3c2RwdlppTUxVOEFaOHhLWVVXOHZBRmNCcHA3M2pLd1Fs?=
 =?utf-8?B?Zis3WmwwZCt4NGNQWjhiV0JTS04yNHhhR2lYRllnNzVhL041MlNBN3p4eTMy?=
 =?utf-8?B?eitZNlNhdUNZb0dqeXg4dW1DUlREQ2t3TnpqUDI3QkRRd1Zod2FZUkorRVo1?=
 =?utf-8?B?emxqelZqRi9QelY4UG5VWW8rVS9wWGl3ZmFhcmh0UDhmUTR5KzZ5RUM5b0Jk?=
 =?utf-8?B?Mys2QXRib3k4cE12ZFYzb09hMmxreHFqRmtXWTNhWmVqNE1XVjVCVWhVZUNQ?=
 =?utf-8?B?YVJvdjhnTlAwTVhCMlR4ZTFKUzZvdGlkTDViWCsxOXVwM1dTQlp3a2NCMVFZ?=
 =?utf-8?B?aEJZYWVWc2d4TlE0cjlrdElyU3dZZHM5aHpXdDgwR2RPMUV2NVk0YmdIU2c5?=
 =?utf-8?B?WCt5N0d0YTRvc3JybFdCQzVhSkc3WFViS0NjMm9WR2UySFBQdkVuNWMzMmxP?=
 =?utf-8?B?NnlGSUFLR2l6eFJjaStmb0VEcFZFWE9wYjR6VmVpSmtRSHUvTVZRNlJodzRF?=
 =?utf-8?B?Qm1zNnd6eStQREVuSS93YlVoeVh5TkJyYXhwK3Zqd1Z1TFJSMTZnQ05ncnNs?=
 =?utf-8?B?d3NLR2NOU0luYW52WEhkY21oQm5ZaitXUEQxNW43U0ZObCtSc0hLUGF1Ulpt?=
 =?utf-8?B?YjFRR1ZGUGoxK0pQdjZ1WkNMc3ZreGVhbHJMekJaRDlhak5uQ242S3ViUDJ5?=
 =?utf-8?B?Tk1HdHdiYXl0TXp6bDVuTlBWUEdDV3hLOTlwdkVDWkkxUlovMitmTDlkck5j?=
 =?utf-8?B?Q3JES0JOOUtLOWhpSWp2SFUvZTlhOXlzRUxoQzlra2JwdGNFR0pEaTJKYnQz?=
 =?utf-8?B?bElCNGJjZGJpTUZ0NzFFc21Pa2xBZDRVYXV2QVg5bE8xK0tzdjBEb3NlOFJY?=
 =?utf-8?B?eHB5aWdyVXdFRzdMdG9rZWxPNjNnSnR4VWR2L3hicHhYZ2hMOStVczBMV0wy?=
 =?utf-8?B?RElvVXFQM3MrK3BXWHN2U2EwZDI1RW9GOGdTN0dYa1NkbEhmK1FDME9tVDdH?=
 =?utf-8?B?Rnp5YXIxZXcrREEzVmduQ3RSeDVQd05EdUM1Y2t2UUR3ZGJwN084b2kvUWE4?=
 =?utf-8?B?MXIzclJjMTNORFhURzFET29jeGNqYkVCcVB1b3dOaXdIWWo2MWw2cncvdjdB?=
 =?utf-8?B?aTduU3BTK0pIbkhZN3dUY1NadWFMRzM3aFRmY3R1aUMyYmdicFJLdFdOL1J3?=
 =?utf-8?B?RHBuSW42cmsyYlV0NC9vL0VIeFd2MFp6cU5CbzBwelpEazFnN3RKajJQcU1y?=
 =?utf-8?B?S09ycUdQcWJuT1h0R2N1QTdqY1MwVU96NXVqemJrWjA2RTRyL28xVXNJZmFD?=
 =?utf-8?B?YWZEQ2NSRHF5cU1KWWFHNDc5dXJwTjE0NXV2aXhXQ3BKNmhqVHBmdXc0ZTU0?=
 =?utf-8?B?b2VjTlRQVDZkUklYRGROZlFqdFQ2SU9iNDJyd3lrUlU1eHVWUHZ4eHRKMFN4?=
 =?utf-8?B?N1hNaVhiMmlUWk03QUFQVnZKOG5FQWwrN1RzS05NWUZMMHZIQUNTMFplV2NI?=
 =?utf-8?Q?WRYz/gam2w5DJSadWt?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 18f7b1e5-5984-4810-9517-08df5487f0ef
X-MS-Exchange-CrossTenant-AuthSource: LV8SPRMB0063.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:31:35.1267 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AnrgbZN1AKBpIWUAuyixQd/IYiBjjNp0/sL5iXr4Eak60kxVlYeUwPFBMOKIG8dP13WLossbxreWHQ6vfB1tmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR12MB8131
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

On 2026-12-07 11:53, Mukul Joshi wrote:
> remote->peer[] is only set up for active vPod members, but the import
> ioctl only range-checks the exporter's accelerator id. An unused id
> makes connection setup run on a zeroed peer: an uninitialized mutex
> and scheduler entity, and GPU address 0.
>
> Reject such ids in the import ioctl.
>
> Fixes: 8c583a03f24c ("drm/amdgpu: Implement UALink handle import ioctl")
> Fixes: aa574f2570d6 ("drm/amdgpu: Resync UALink ring wptr after reboot")
> Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
> ---
> v1->v2:
> - Add the Fixes tag.
> v2-v3:
> - Drop redundant checks.
>
>   drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c | 21 +++++++++++++++++++++
>   1 file changed, 21 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> index 942292c40dce..f3fad3fd4714 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ualink.c
> @@ -58,6 +58,8 @@ static void amdgpu_ualink_reset_peer_rings(struct amdgpu_device *adev,
>   					   u32 remote_accel_id);
>   static int amdgpu_ualink_ring_resync_ptrs(struct amdgpu_device *adev,
>   					  u32 remote_accel_id);
> +static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
> +					 u32 accel_id);

I'm not sure I like the name. But see my comment below, maybe you don't 
need this function at all.


>   
>   #define STRIP_NPA(addr)						\
>   	(((u64)(addr) & ~AMDGPU_UALINK_NPA_ADDR_GPUID_MASK))
> @@ -3899,6 +3901,13 @@ int amdgpu_ualink_import_handle(struct drm_device *dev,
>   		return amdgpu_ualink_local_import(adev, remote_acc_id,
>   						  &handle, fd_out);
>   
> +	if (!amdgpu_ualink_peer_is_set_up(adev, remote_acc_id)) {
> +		dev_dbg(adev->dev,
> +			"IMPORT: remote AccId:%u is not in the vPod\n",
> +			remote_acc_id);
> +		return -EINVAL;
> +	}
> +
>   	xa_lock(&adev->ualink.imp_xa);
>   	imp_xa_node = xa_load(&adev->ualink.imp_xa, handle.handle_lo);
>   
> @@ -4506,6 +4515,18 @@ static inline enum amdgpu_ualink_addr_mode ualink_addr_mode(struct amdgpu_device
>   	return adev->ualink.info->vpod.addr_mode;
>   }
>   
> +/*
> + * remote->peer[] (lock, scheduler entity, ring addresses and sizes) is only
> + * set up for members of the activation-time snapshot.
> + */
> +static bool amdgpu_ualink_peer_is_set_up(struct amdgpu_device *adev,
> +					 u32 accel_id)
> +{
> +	struct amdgpu_ualink_remote *remote = to_remote(adev);
> +
> +	return remote && test_bit(accel_id, remote->active_accel_bits);

Do we need a range-check for the accel_id? It's 10 bit in the UALink 
handle, 0-1023. But remote->active_accel_bits is only 256 bits wide. 
This is checked in amdgpu_ualink_import_handle. But it would be safer to 
make it self-contained.

Another idea is to put the checks in amdgpu_ualink_setup_connection. 
That way it would catch potentially bad accelerator IDs in other 
situations as well, like a remote driver sending a message to a peer 
that it shouldn't.

Regards,
   Felix


> +}
> +
>   /*
>    * address mode and NPA address for ring wptr, rptr, wb status, wb data
>    *
