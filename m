Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3B8606A332
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 13:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Wy0JoQ4U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A23F10EA1F;
	Wed,  2 Dec 2026 13:23:01 +0000 (UTC)
Received: from BN8PR05CU002.outbound.protection.outlook.com
 (mail-eastus2azon11011039.outbound.protection.outlook.com [52.101.57.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 349F610E41D
 for <amd-gfx@lists.freedesktop.org>; Wed,  2 Dec 2026 13:22:55 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hGsB5BlOWfxG2ntEcqxjMkWGhrn65pWHwt9PApgdyrpRgyG2MD4Pjd99n0EAcqFtA1ekHdu80Y8gZ2fH1rNyjF6KP+4fTARqroWFNJ0jNGBW3FtuvxuJa1eSKaBz04xwSrQfgzn1rPMcpogH39O3F0jv7R0ppyJy7G3viUzizTTRj3Xhy47VOuCVJzX+5zQL5QwahzKo7aR2u3OE7BbYQirC9ltD8fMKEO75Cr8/zPqMWBrhtd246sZetSsv2yKpguB0PjgjEu7LFjLGNqgNhsOhpTifnals+G9PMGRdA6f0rHq4tfK8QwfS2rYSQj4WqX3Qbqdpue2zQ7g0gSOC3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yBVOJEQLglWe80/8ltRCWlnhyV0DqqAG2G+igRTztdo=;
 b=vT1voeyNyJiLFuAtW2Yx4i8xA1hf8IRWDSfv20DLljS7KJOyRMxrIqO0p9jb9DmwX/6wvLnZRPUC+1bg8XOh0L6ULH25egtMpMwXmx2kfExQlsD0hj7rwHsMfSy6qqn5RqQfM5mME5M/XoogTHHd4unYcoRcWBNI79I6zTwHCULyLkXwzuEljVl+w6KJB/0juDz6Z6I8nr1S+U83nstM3n05H8+9mCDio2iJEPj6ETQjPFyJgsswXehVgEehDwBFAXfmC0Y30yI8iUOsNfyJOiYIMtXBzFalheZ3l451xTzj2cPVDhj6rW+2dol5c/8wbBIZtZ2eORgQb0X7j3J64g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yBVOJEQLglWe80/8ltRCWlnhyV0DqqAG2G+igRTztdo=;
 b=Wy0JoQ4U1L/+6sfcPnEyM4b2y+zrwmaVu8Keqt4m5hArxUWjvzK3yqO/+gp7nnpCl14Z9tppVoxsIl+OE476Yh7u30vZTfYxru3xlOybM58xgGZCnywudRRBx+sEzDUegBc3amFdUZoo2iesUiivgOwsG2Fg5C2RA/qu33OVc/M=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CH2PR12MB4326.namprd12.prod.outlook.com (2603:10b6:610:af::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:22:51 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 13:22:51 +0000
Message-ID: <089350e7-17d7-4f1b-accc-73e1dafb4012@amd.com>
Date: Wed, 2 Dec 2026 14:22:47 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amdgpu: Report SPM VMID root BO reservation failure
To: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org, Sunil Khatri <sunil.khatri@amd.com>
References: <20261202113037.1806655-1-srinivasan.shanmugam@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261202113037.1806655-1-srinivasan.shanmugam@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0134.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:b9::8) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CH2PR12MB4326:EE_
X-MS-Office365-Filtering-Correlation-Id: d49a7571-2aac-4317-b48e-08df50775dc8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|56012099006|261021123027099003|11063799006|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: z1ib0UNiQ3ZVht2k1oGS8DdTdNxWsObDc8c//X+5rrW6YTZ1Kt4oeGh+KAN3BkDMaK7cZOHu5N3qfbayGWen8eNHXBiZoQ8t0Q+xDwSwk1n3Vf+5IOYuyuN+qbpWYU6RdOjsgN4hRyaDv+0WyXr2Xvrzx0CCrpPGQPO+kFenQwR4QLQKQEFLarV3ARd/pikaw7U94qdXrHxmiBrpcB3szIHfYZ+/cJxRJjuU7Exu8jT5gvbamWrCf5lE2kG2/ENxJRhfUOJlv9pYo/bNM8rjlYVnv9Cz6oRmlHKSqBtjTtdua4AtVLVGM4XYE4BGO8XG3ftTtS9oW7TfaFhGuL5UvZkYuRJUl8xBj9z5MpcXI5VJk8XeDhy56n2mdaF4427yrpBkl5nkhxCoGjgxYogjSqTJtk+00A+p2f5nTwMwfPfhKz6fR39Ho7wPKE95s7zjVOrzQueFANx/bcG+a6oQALEU9gkSCyRoL7O57wkMbCchSxE17pbOoa8zr7LI2ayswsMiIT814GGSZ+KNqVoPXrb3dgJq3xVOVmc9mM5YyXfECd4skaped7hZ7qW6l9xDjuTE1d7FQsf4p2nWiY9rE1r+4NCCkeWXYec25dVrP4V1RUKNFioT5U8h+8VSEBxZ7H9wtsTAeVsZtCYOrGQoOLkymNiUTrK8mlHO7dl7Jvw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(56012099006)(261021123027099003)(11063799006)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QklJN1B3ejh5bEJaWE5pR3RQNHBxZ2JEWU9NOXE2WnlWSmNQbS9pRVBTb2VO?=
 =?utf-8?B?ZFg3b2RLSTgzQ3dWeUZrUnVINmhJcy9HekV3eWNVWFhmOEhnU3dOOUhVdTBP?=
 =?utf-8?B?aHVqYVFFRzRVRlhabXVBYU41NkNTZE1lWlZwc3ZBbEFWWDY1S1RVRXV5T0d1?=
 =?utf-8?B?eEd1NHpwOVczeWpNMVRNcERjamU5UDdUTUpwcHRNNUZVNkFBbVF3aks5S0tN?=
 =?utf-8?B?dDdGQlhYaE9DUnRJdndMRW9adDdNdGtYYzBmcEVuY3hCWURVUk1hSm8wd3Ft?=
 =?utf-8?B?ZXhnUUNHd2Myam9JQmJVK0gwdjM0VGMydWV0S29VSURFdVlKWmxFb0JPK3Na?=
 =?utf-8?B?Q3BFUkMzdnQ5bWZyVzZuTFpheHp6azJCak9oeTBtSFE3a0l3SXZhRkF0Yi9i?=
 =?utf-8?B?ejhWRkxxQXV0RnFobnc1MGdhd0EzUUpBdnc5dzdlaDZyQnRqWnFkc0dCQWs2?=
 =?utf-8?B?NzVKUW5MSFN2QmtQZU1xbGYzNmFrK294QlpwWHJXQXZLd2NyK1hFZ1JicE8z?=
 =?utf-8?B?Nm8yRE9CN244UUcrTlZzTU80aGNYaHh2VGlKUGZnQVZxK2hQTWswY1dRYUNq?=
 =?utf-8?B?elJVMjZ3K244bnR1dVg0QlU4M2VWc1llMml6MjFWeThxVklxUXZuSkt4NXRj?=
 =?utf-8?B?RHdya3hjNjF5djRuZHFGbnJBRFVDL2J4TUE1WU9GSEgrNktucE1QdFFnMmVI?=
 =?utf-8?B?NlJrak5VaHpsd1I4OWxnVnNGVFl1OFNDUzJkR2xUUFpyRVh6blZRV3I5VC9q?=
 =?utf-8?B?Nmk3NzV2NEc4VVpKNkFTWXMya2l6U08wU0djOExYQ3ZoSXllMEdoOGYrK2Zy?=
 =?utf-8?B?MTFSWWwzVzR3SXFGeG8vcEFjVXBvN2ZscFBsSHpBT1ZHcnBQeU9mL1lscHcw?=
 =?utf-8?B?Z3daZURUMDR0QlJMcTJyMTBXWGIxZ2JjNDBHSDZUT1BIMURZbFk2bGg5NnpO?=
 =?utf-8?B?bzNVUjErU1duWXVRTHM1dWkvclNidmRSOVluQUxONjI2Nm45bzNuUHZFVnhh?=
 =?utf-8?B?YlpjcTRVTEhCdlZpTE5qRUx4VHZSSjYvbTdVTG03NUJoN1VlcG8yWG0yTTQv?=
 =?utf-8?B?Rll4bXJJK056VjJZdHpFOEtRazc5Rkx0LzF3dVpqVlBTNWo3WWpxSFp2RXMw?=
 =?utf-8?B?SHFQT0p2OWdOL091MFU2U0t4YVBXcDBHckF3bUdOSHRRczNWMzgxU09tRFl2?=
 =?utf-8?B?UW9rQ0JhUjQ0NEhKQnQ3SkpEczM4dDN1T1hxYXJscFpmNUVaRkpYVjNxSUdx?=
 =?utf-8?B?MnlQRlI5MDM5aXczZDk0V1JhTHJzbnV4bWtvY3dmQ0dsNVNENXF4SVFtTkoy?=
 =?utf-8?B?ZERrSXpVNnZYV1htOHhkUVhvbGpnWlJyNkxnSmYzb2RaMkpCM01LUlFLUzZZ?=
 =?utf-8?B?eDVqSmpSSmtMYVMxd2xGNXVlV1d0V25ERWErN1kyUSs1Q0svMHhQdkVOMm1h?=
 =?utf-8?B?cXNobUxtMHlVcjlsK0lYK2hlNFNscWJPa2gxeStXRUtlUjBMM2F1REFOSWxZ?=
 =?utf-8?B?WWxsSm11eWo4SWR0Nk40MXJ1S1VVMEQ2dExJZjBaNFlYOUk4Nld1dmt6aE1O?=
 =?utf-8?B?MGhEdnR3aWxBUjBrcFNLdjVxQmhGalRXWXlQQVpaSUxMMVVoeE1GcUZZYjZF?=
 =?utf-8?B?ZVZCRFNHZ1B2eVdUWnBKRDg3WGJsNmtKYjZMTXZoc3l0aDJSZmlyRnFWTERB?=
 =?utf-8?B?TGJGQ0twa2RyZEczbXNpcHc1bEJGb0FmVU83enI1dmdSaW1ocWYrSXFlWmdz?=
 =?utf-8?B?NXBxc3M1dmdhYVNRQ1A5c2doRVVGZk9Dc3VhUUJUQXZYYTVRQXRoS1gyaUx6?=
 =?utf-8?B?aVIzbGUvMTczOGxMUExyVHNiSWJLblIvcWxTbHVUbnlKOGVwRFdkMXp4ajd2?=
 =?utf-8?B?N21MdEgxaWlVbkdhajhaWG5vQnVlUERMQ1ViR3Q1eENzd3RaSHdxS2V1L3V6?=
 =?utf-8?B?OVIvb3YveS82SHFLcDN0SFRZalZHVXQwc2hVTjBES2dkZTMxMlBjVGMvREt1?=
 =?utf-8?B?UlZUbkpkeGNHSVEyOVRrVXlqZk0xSHUrSXZQNDJtY3U5aE1DU2xNWm92SDcr?=
 =?utf-8?B?UVlGYmQzeG03Vm4rNUFXcnhHVXpvT2RNdmtjRldGMkJ2UDFnakNkaktsM3pq?=
 =?utf-8?B?VFNEdjhsMEdjTllPMW5uajUvek1xZUJjeCtESDBCOU1xWkplbFZrVVd2bDRq?=
 =?utf-8?B?MTI5dUlibTF0dUo0ZTlvT2t0TFJMOTdESjRIL1luUHRQZjNGM3dEZE1Ydngy?=
 =?utf-8?B?OGp1V2FFTTRtZUIxZm5oZ3piSUJDM2lGNjVIdnp6eXIyWVVOc2tjNnduc3VV?=
 =?utf-8?Q?YaxRaKDfR94IFzJ4u7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d49a7571-2aac-4317-b48e-08df50775dc8
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:22:51.6278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aa/A1TBvcVWXsul96NUTmOF4sHMMWz9cHG3/2ugiYIPLyx+85TGkfj4TBPScbqTN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR12MB4326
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

On 12/2/26 12:30, Srinivasan Shanmugam wrote:
> The reserve ioctl can report success even when it fails to lock the root
> page table. The SPM VMID is then reserved without being bound to the
> process's page tables.
> 
> Lock the root BO first and return the error if locking fails. Reserve
> and bind the SPM VMID while that lock is held.
> 
> Fixes: ba56c52af8fd ("drm/amdgpu: bind the SPM VMID's page table to the reserving VM")
> Cc: Sunil Khatri <sunil.khatri@amd.com>
> Cc: Christian König <christian.koenig@amd.com>
> Signed-off-by: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>

IIRC Sunil intentionally moved the VMID allocation out of the reservation lock to solve a deadlock.

Please double check the git history since that most likely introduces the original bug.

Regards,
Christian.

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> index 19177ff37ac8..8eb5f28bca7d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
> @@ -3051,11 +3051,15 @@ int amdgpu_vm_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>  		int r;
>  
>  		/* We only have requirement to reserve vmid from gfxhub */
> +		r = amdgpu_bo_reserve(vm->root.bo, true);
> +		if (r)
> +			return r;
> +
>  		r = amdgpu_vmid_alloc_spm(adev, vm, AMDGPU_GFXHUB(0));
> -		if (!r && !amdgpu_bo_reserve(vm->root.bo, true)) {
> +		if (!r)
>  			amdgpu_vm_spm_update(adev, vm);
> -			amdgpu_bo_unreserve(vm->root.bo);
> -		}
> +
> +		amdgpu_bo_unreserve(vm->root.bo);
>  		return r;
>  	}
>  	case AMDGPU_VM_OP_UNRESERVE_VMID: {

