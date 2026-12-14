Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F983606A31D
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 19:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=AWygs+RB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B87DA10E328;
	Mon, 14 Dec 2026 19:20:05 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012012.outbound.protection.outlook.com [52.101.53.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A7B1510E328
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 19:19:59 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JriNhUXXpymGxGKAc9BfiEjeYsDdkWxq81tli1yocNdWGEl2Olz9LFnsJD/YdqAGDWkdysmlox12spTn4+xPtuz0yh15hIFGT5NJwpnYR0j719HPlfwi6579EUYnvppOD13OjLBkYdqsL41WpPau3/589qhdeNxBpqmpIdp8JvsTLSrJLpL1uXW2Z4aDwNhZvFuwmnmSam5N/+s9sci5/IhpB1Bx/et7y5OM65kCbLaoSy8W7ukWofDwnOdEAzxkvKE7fCX/5QxdLr8TQOy+7NqgiI5EENi/nFEu9UrUwvpPmNfxLuirwLxOqYXh0oHzZ97oVV3yUa7W00bqrBAskQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vQH1eHpdCe4+h5bCx0BkDLyPyAB+lWVNqtAXoPaIpmk=;
 b=ikmRZkgZXlFxBcbe09vKezlglguzz/hHQ1R5gOmi1tzTG1edjZPzjuNEswvgpxNBKxkEUlqCSl9YJuNDy0FHwlPqnVawLhcz9z75wh00Y4v+5cXgLneh+dShVd4h0dYlo3ki+p9fbqCRRt2ICpRBAUewxlhh59pJuM1d7ZDqRp/L44jXniiPO4vIWGjd/bEcGCqd+bq1RIP3qJ0tQWZc9tjd9nXHnZjGPFzhEJ/0m4tnh9YCv2Xao5uqnjuWHQNU+Vq7DKBJNFd0O/cyoxXbqeF66USC2FoloRMj4rr0OwZHbXmu11flyk7YUWki6N20tE/3a6nMLU1Mgq1iIaMqBA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vQH1eHpdCe4+h5bCx0BkDLyPyAB+lWVNqtAXoPaIpmk=;
 b=AWygs+RBKErGJQnp3zV2yvN5gE83E0drHTzJ27eiz6yL5Nrb1lUbwB0bpnC1lTQZIh3G7cJsYXyOwLWZMmpsj7NpMCuR5l2xLuQmT1/jnwJVVHSbYUNXX2r6WqO/XMWgnXJi36kFCLodGqfFG6Sm+Gc0tqOG0hjmTBudVAYAn74=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15) by CH4PR12MB027447.namprd12.prod.outlook.com
 (2603:10b6:610:508::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 19:19:57 +0000
Received: from PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4]) by PHXPR12MB999256.namprd12.prod.outlook.com
 ([fe80::9cc3:e12c:d992:4ce4%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 19:19:56 +0000
Message-ID: <b4fe4f37-3832-4ee7-b74b-cb58f136380c@amd.com>
Date: Mon, 14 Dec 2026 14:19:54 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: add SDMA activity counter for GC 12.1
To: Alex Sierra <alex.sierra@amd.com>, amd-gfx@lists.freedesktop.org,
 Harish.Kasiviswanathan@amd.com
Cc: Felix.Kuehling@amd.com, Lijo.Lazar@amd.com
References: <20261212183019.662478-1-alex.sierra@amd.com>
Content-Language: en-CA
From: Mukul Joshi <mukul.joshi@amd.com>
In-Reply-To: <20261212183019.662478-1-alex.sierra@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YT4PR01CA0328.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10a::18) To PHXPR12MB999256.namprd12.prod.outlook.com
 (2603:10b6:510:3ca::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PHXPR12MB999256:EE_|CH4PR12MB027447:EE_
X-MS-Office365-Filtering-Correlation-Id: 2221a281-e052-44ba-8fb9-08df5a173d32
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261022075727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: IfRGWFUwRKxpRG0UmrMWw+mExPg5oQpdj0uug4x5a+uc0ypScDOJhc5yzmxpbqRgjV0JkYOOvmNM6PYZBuoyvkeasMAxdCXUZD8E5v98FuYM9USUrhRV0WDZvitgujkRjNSZ81BEOpCzMGJKeKjiXV7Esj4kS1X7xzb7fSvFnMnSn9smS9bAZIbHM6VDMdWWdWvqHW2M12D8CRnieyNztfHVK5Ssyi7cYQ0c9KgPUs/EEB+uUVmlDA1o37fe+aE4UZofk2qPG7BY8r1wVy521uyMJIrvNp/9oZTjVHW8NC/uNbrDkedKKLb2vXWci/8NP1LNqSqd3vaCLPdBZdblebT6u0PSKI6/M0ZLeFABiiljvHF46lAEtoHVvj/prgdmI2+kWz8eWD/qsfaziopgsZNSjLtE2MZP6wE1iWXJ1oXxSuqUq8GuHZVEIkh4Hrnwi+CjXHHFyXbpSHxXes+i7dcFuxH/PepJU+W+MHStfkmjm8PKwNspD8sztjXg1pbwByGdhuj4Hq8aeCwC0ci91G29CErEjbH5v7P64UdxInWoo3AVIFnURrBUTsB5xcPPgJkkZZzXQfbD/OOkfvmnArv9CSZc74hoMNS7hR6IR4wpuxbacztVrTdv9qsWtpleSjL37PPwdxdlIoIUYdO4VzxDTexgk+L7LnbypanzwzE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PHXPR12MB999256.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Rk5VRXdkNm9QaDFKdkhOZlFYSjJUYWM3TzdDdE5iYmhCZG04VTA0M3dYd0cx?=
 =?utf-8?B?MDNJRDZPKzBLRkZYWTEwZDJpQ3h0cUhCWElWdnJLdnU0ZmlTQ003dXNjT2k4?=
 =?utf-8?B?MTAzTHQvK2pOYVNDYUdsU2NYanlhWGk2RVU3Z2txS1BRZ1M1aWJxclgwN21o?=
 =?utf-8?B?czMwMUNqMDU4K0crZy9jcTlDUHJNcTdOVVRKWWdQeHU0RGUwRTBYNUw5ZDJ6?=
 =?utf-8?B?TkZCQk5JMFdIYWw2U1AzOVFwZ2s3QzJHcURwNHRTOWVnWmMvaklhK1YvN25L?=
 =?utf-8?B?Q3JSRnUyNURZcVpWQXFSYWx6WHV4bkxzUUJGTVI5TnlveU9sVWFDazRpcEhF?=
 =?utf-8?B?Ty9oL0d3dklQS3dWbzV5RGU2Z0YzWWdVTnVSRGNpbVNDczR1bGpNREEyMVUy?=
 =?utf-8?B?NmEyMldkZ0gzRzNuMSs5M0l3eXcxTUEvcnZmajA1QjJPbXJydzEvd1hCUG1D?=
 =?utf-8?B?ZC9qdWVqYkY3Vy9BQkNPQVJSOHJGcWg0TGZLak9vVG1iYm02T21zaTU2Z2wx?=
 =?utf-8?B?UGRBbkFVMkJwN09sWmVVS0ExMlpUNHpiMHFrTkg0R0lkWEVuc1V0N2d2dUx5?=
 =?utf-8?B?UmViU2E1OUdKcnJrMVVWVVRINklMb1UxNnFQMUZQUUdpNTBuSFdLbXREVnpa?=
 =?utf-8?B?YndmakxpRVQ0WnBPS08yK2VKQXpBd2YwQ1oxc2xxM2NIK0o3dFc2TXBKeisy?=
 =?utf-8?B?SnFBSXJWR2VQeVV1L0hlRmhqOXY2aDNjMnRpRGdLNmV0MVJSTDR4OGdrRDRU?=
 =?utf-8?B?Ynh4Wi9yaXNIQWN2QUpiaEtBMEVzT20yUmQrK1VKY2ZSZjZhblVPOC82aWpB?=
 =?utf-8?B?TGtteUs3dDJjNkR4V2pIUGZNVXBYMVZzYXJaSTBRdk5Yb1B4WWpISy91aHJO?=
 =?utf-8?B?aG1GZjRjTks2d2ZNS3QvUTAxVmdzTXFXa3Nwa3F5QUlEY1BXOCtha3dCeVRj?=
 =?utf-8?B?ZTNDTngyQzBMak9wVmlRTkR5Nll4anhBaFpVQ0pDeld1dU83NHlkQTIreHBK?=
 =?utf-8?B?UTN3QXV6TzJNbTdEMTZEWlVkQm82bkVOQVZGRjRsdlh2M1B5YklVUThPMnBG?=
 =?utf-8?B?MFVqZVRRQ0VzLzV0NFptbFhqVXZ1YUdEZlJ5M1A5czJ4aEJ2cS9BTi9HQ1E3?=
 =?utf-8?B?Zm0xaXVlaTVUVHBYWFU5cXZLNlllRzRvTllnNkFiUTQrdVJEL2NGME5uSUpR?=
 =?utf-8?B?NkhFZ29xOGxhWVNTUHVEM0lmMmNXZDNxeUxsTmEza2lYbDlvZ25uYmpLMUo0?=
 =?utf-8?B?WmdybjlaNGJlOStac1I4TWcvSFk1MnN5TEd6RnVhdk1BUXdTYmJzSmhySlVq?=
 =?utf-8?B?Z3kwbkYzOHVkZ0VOTGxGT0k0M3g5WXFvMElXT0o0SDFKMCt6SVhkOSt1K2RN?=
 =?utf-8?B?S2EwSmNMQmNObTA0MDRza2Y4cVlvemZCNEtVTDA3YkQzTWdJNFRPdzRuK1V5?=
 =?utf-8?B?UVVnd2M0RUthcWsxNmpRa1VTdXd3V2tRSWNMQllWZlVWY2NHN20wSUhGMnN6?=
 =?utf-8?B?RENhWnhjS1lGdXBINDU2SmNMWFRMQnlxc1hFNkxHWDZ3TWxPdHJ1UCtIc0ZO?=
 =?utf-8?B?YXpoU1NFUEdHYk5MVHY4MHFER01ZMzRqNCtYOTJyMnRvZHgyN3ErUUhhTVpp?=
 =?utf-8?B?RHVQTE1seUc4bzFjTjYrcTRST3A2U0p4QjlSemdJZUZ1SkFjMlFxQnVzZ0tJ?=
 =?utf-8?B?elk1V2FuQXVjZXQvNWMxV0RNakRJbEYyNjFYeEJsbFkwbEU1bERwRTAyUHc1?=
 =?utf-8?B?U1RDbmF1L0g4R2FEcyt4KzVLb3J0MHhWOGxrN3dzYzUwVUFQME1WalRiVjJX?=
 =?utf-8?B?S2Y5VndVWmRybkQyYU91SC90ekc1TlV6UmtUVGZPQWZmSk85OEphYy85V2hL?=
 =?utf-8?B?ejJsOS9qK29jMEM4WmlicjJBaUtWUG1aL1FaR0laaTV5aVcrQm9XMTE5UWdV?=
 =?utf-8?B?bjNwMHBURDZZdVBDSjhBT2E5OWZFNU5oSVZmemh6YUZNQzJqUnFVZnZhWDNj?=
 =?utf-8?B?VHJMbnozM0U1a2Zzd252cnM0cC9ldEgzYTJSaFRZVGM1TlZGNFdHck56RDRJ?=
 =?utf-8?B?NHllRlNiVmJQVHlCelFHRlFWaktqK0MvQTZMTGl3b3NrZFlwUnVRenhLVXRO?=
 =?utf-8?B?ZEROTTdMMHp1OXpsNmF5Y3I0VVB3ZzNWbXNmVVUzdTQzaFI2cEg3SDBZeC91?=
 =?utf-8?B?eGpFSUF2Vlk5UFpwZWdoRi9HaStyUWUzekRrQkRBTWQ1b2R5TEh1bTdPSnRC?=
 =?utf-8?B?TlM2WGM3bUFyUWZadGt4RzhRS0dJRnJJTXJ1eUxDNzByRjRrVDVDUUZMTFJm?=
 =?utf-8?B?MXBFYUlIR3dVRURkOE1tZEZxTkhGV3NoTlhDSEpLamVCTDdFbGZtUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2221a281-e052-44ba-8fb9-08df5a173d32
X-MS-Exchange-CrossTenant-AuthSource: PHXPR12MB999256.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 19:19:56.8613 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sa5HOc6MxYrwrrY/qMwY+i+tCKMQ8dG2rQTaWECOf8pdcK2EOZWu8NS7ob3zp0gIjeJsfDGxtEeVAz4WYrGyow==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR12MB027447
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/12/2026 1:30 PM, Alex Sierra wrote:
> KFD reports per-process SDMA usage in
> /sys/class/kfd/kfd/proc/<pid>/sdma_<gpuid>. Without a kfd2kgd
> hqd_sdma_get_counter callback, KFD falls back to reading the counter
> from the queue's user-space RPTR + 8, which SDMA v7.1 firmware does not
> populate, so the value always reads 0 on GC 12.1 and amd-smi reports
> SDMA_USAGE as 0.
>
> Implement hqd_sdma_get_counter for GC 12.1. Locate the HQD slot holding
> the MQD by matching RB_BASE and DOORBELL_OFFSET of enabled queues, and
> read SDMA_QUEUEn_UTILIZATION_LO/HI. If the queue is not resident, use
> the utilization value saved in the MQD.
>
> Signed-off-by: Alex Sierra <alex.sierra@amd.com>
> ---
>  .../drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c  | 52 +++++++++++++++++++
>  1 file changed, 52 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
> index 4a56b949195b..e61abb1154c4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gfx_v12_1.c
> @@ -27,6 +27,7 @@
>  #include "gc/gc_12_1_0_sh_mask.h"
>  #include "soc_v1_0.h"
>  #include "navi10_enum.h"
> +#include "v12_structs.h"
>  #include <uapi/linux/kfd_ioctl.h>
>  
>  static void lock_srbm(struct amdgpu_device *adev, uint32_t mec, uint32_t pipe,
> @@ -379,6 +380,56 @@ static uint32_t kgd_gfx_v12_1_hqd_sdma_get_doorbell(struct amdgpu_device *adev,
>  	return 0;
>  }
>  
> +static int kgd_gfx_v12_1_hqd_sdma_get_counter(struct amdgpu_device *adev,
> +					void *mqd, uint32_t num_sdma_queues_per_eng,
> +					uint64_t *val)
> +{
> +	struct v12_1_sdma_mqd *m = (struct v12_1_sdma_mqd *)mqd;
> +	uint32_t sdma_rlc_reg_offset;
> +	uint32_t engine_id, queue_id;
> +	bool found = false;
> +
> +	if (!m)
> +		return -EINVAL;
> +
> +	/* The HQD slot is picked by the scheduler, not by KFD, so search
> +	 * for it. RB_BASE is a per-process VA; also match the doorbell.
> +	 */
> +	for (engine_id = 0; engine_id < adev->sdma.num_instances && !found; engine_id++) {
> +		for (queue_id = 0; queue_id < num_sdma_queues_per_eng; queue_id++) {
> +			sdma_rlc_reg_offset = get_sdma_rlc_reg_offset(adev,
> +						engine_id, queue_id);
> +
> +			if (!(RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_CNTL) &
> +			      SDMA0_SDMA_QUEUE0_RB_CNTL__RB_ENABLE_MASK))
> +				continue;
> +
> +			if (m->sdmax_queuen_rb_base ==
> +				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE) &&
> +			    m->sdmax_queuen_rb_base_hi ==
> +				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_RB_BASE_HI) &&
> +			    m->sdmax_queuen_doorbell_offset ==
> +				RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_DOORBELL_OFFSET)) {

I would recommend to read the utilization registers here only instead of
below.

It removes the need for the found flag and also tightens the timing gap
between checking the RB_Base, doorbell_offset and the utilization
counter read.

We can just return from here only if the queue is found mapped.

If the RB_BASE or doorbell offset doesn't match or queue is unmapped,
then we return the MQD values as done below.


Regards,

Mukul


> +				found = true;
> +				break;
> +			}
> +		}
> +	}
> +
> +	/* Read the live counter if the queue is resident on an HQD,
> +	 * otherwise the value saved to the MQD on unmap.
> +	 */
> +	if (found)
> +		*val = (uint64_t)RREG32(sdma_rlc_reg_offset +
> +					regSDMA0_SDMA_QUEUE0_UTILIZATION_HI) << 32 |
> +			RREG32(sdma_rlc_reg_offset + regSDMA0_SDMA_QUEUE0_UTILIZATION_LO);
> +	else
> +		*val = (uint64_t)m->sdmax_queuen_utilization_hi << 32 |
> +			m->sdmax_queuen_utilization_lo;
> +
> +	return 0;
> +}
> +
>  static uint32_t kgd_gfx_v12_1_get_hosttrap_status(struct amdgpu_device *adev,
>  		uint32_t inst)
>  {
> @@ -665,6 +716,7 @@ const struct kfd2kgd_calls gfx_v12_1_kfd2kgd = {
>  	.set_address_watch = kgd_gfx_v12_1_set_address_watch,
>  	.clear_address_watch = kgd_gfx_v12_1_clear_address_watch,
>  	.hqd_sdma_get_doorbell = kgd_gfx_v12_1_hqd_sdma_get_doorbell,
> +	.hqd_sdma_get_counter = kgd_gfx_v12_1_hqd_sdma_get_counter,
>  	.trigger_pc_sample_trap = kgd_v12_1_trigger_pc_sample_trap,
>  	.setup_stoch_sampling = kgd_v12_setup_stoch_sampling,
>  	.get_cu_occupancy = kgd_gfx_v12_1_get_cu_occupancy,
