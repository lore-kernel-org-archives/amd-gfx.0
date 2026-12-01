Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F0D5606A31A
	for <amd-gfx@archiver.kernel.org>; Tue,  1 Dec 2026 10:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=L2mnsIos
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BDAE10F752;
	Tue,  1 Dec 2026 10:22:59 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013051.outbound.protection.outlook.com
 [40.93.201.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4D1A10F752
 for <amd-gfx@lists.freedesktop.org>; Tue,  1 Dec 2026 10:22:52 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cIE+MlR4jeYpLlK9kvFyWOAGgwrFk0eIms7xtT4YTOdetEmw5rQdMNAG9vA//49bfSPPy/3wfkDj9WkoyGyg07HXDEa0y/MegACM4Y7dF8uLYWVIhM0BypOKnj2ZqSxbHQstklmpwmWQF0zfF21skeJiSCfUOo5d2mVkAzqjgzd6DCHvGrk/EUlvpLGbzoQ61MKUFnLM3OV7x9Vg/90VE0DMPlCr06u2VI300wA+shRohbvJ2tMXJlLb6KMi995brIRMQFGoIdwJr5GgkVHiuFIwU+GoOaiIeMfprM4yj6dJa/G+5zJ/TDUAKdjGyn/WJE/HiI7Uaw3UN1o/6AUEeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iTl9Lq+Z6tdEbNqS6Gi7jusFdXcZBypW0HrjrWFDtk0=;
 b=uICXbi0YJBCN+wsHtw/8Vr9hfVIac8SBz6xx6enYBbwZkEVz64Ab44ptAHn9pb/UPYtyvFo1KlEY7y+d+lSLvJsAI1n13t9AeyXkxEQrvtp0Jsp6IhLI5t0dogwntuVEfab27I43JHjM6E/quM+07G7+whI03ft0p0LTsqtpe8M4vfdYVuJkAPvvjrhNm1I4rKKbCxwKWFuwp+PAqavA15K4LU5rSZL/tvs9l7Y3ewX2E/Ol8H/f+1EObsRODi46kcI7JCNVNos4KUZ7TE7M+OjNpQ4+5sNa1qi1K7PMLDmf/hiMo2EAYy9p4UcXU7ew4/tqEZLIn2LrHOw9zxSfEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iTl9Lq+Z6tdEbNqS6Gi7jusFdXcZBypW0HrjrWFDtk0=;
 b=L2mnsIos4hecX+HnuygjiycEzqAIki0EpmQzw2J1O4Emga/bxSmGqIxRuKbOBGqsuheXtQkyUF4EgU1dMkrppR2WVBIxafPTkjxdAswck6KF7SnOsDRIg6reyXRaQwljD/FgDa/kahwzKvkdLpujTMbYyPri0slPxZyozXXI5q4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by SA3PR12MB121967.namprd12.prod.outlook.com (2603:10b6:806:58a::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 10:22:49 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 10:22:49 +0000
Message-ID: <e8f34eae-d06e-46d9-961e-6ec0c4caaa79@amd.com>
Date: Tue, 1 Dec 2026 11:22:46 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/3] drm/amdgpu: implement IOCTL specific skip resume
 list
To: Shahyan Soltani <shahyan.soltani@amd.com>, amd-gfx@lists.freedesktop.org
Cc: alexander.deucher@amd.com
References: <20261130204127.95599-1-shahyan.soltani@amd.com>
 <20261130204127.95599-2-shahyan.soltani@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <20261130204127.95599-2-shahyan.soltani@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR0P281CA0189.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:ab::20) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|SA3PR12MB121967:EE_
X-MS-Office365-Filtering-Correlation-Id: 75bda7e7-f262-417a-dea6-08df4f950c92
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|261009221227099003|261009223027099003|10067099003|56012099006|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: RE0fZflXo7tIYmzEue/rd06c2IvuuCJ9tV271iVNmEfR013efJVaOjMsN+5jPhaOwnpdel3s23nqiXcOR/pnVB7uFy+QoHa1yihLC1xKFRNJ2gVMmY26NfAhFkyjqDuMF48EMgtKM50+GQnIFLfyTWWKTMfHzvZ/rlRz5doNkCBSyROR5eVGxeKq4UfEarg7qx1KREHhy3ry+ZGLmz8vCGBR1X+7VHtC7wIpS1MMQMSF98F8W56b4bmaNlWnI0atW7l/4yA3bIWpu2648i7cN+HcSgaUrhAUaq7rSvK34PDZ5eaYhmhTamWVqKF34pEOWRsee5nTLlqrkRq3KBhuL/hsg2gI/pHaaDaP0xfxC9mSbcHXTqzWxG6sdCtNT4nVV6bfAhXQ28qPoTmRlVhrrv2OmgF4v4Rudz1hfiOQy5dYaG23vePsyIU2DFSZ0yo19KejAl/N325nVy/AiC7kW8sVrp63u/YggpYTebSgxIyQRvBVGahSxKAkAvG/pHbGfln5NNyDu1srg4lr8/efkWmAzQsIQ23Ws7PJBMSzStvc8KlX9bWls/Qpr4Ax3/NXm99TViwxLNHja1LaN+So8+44aNnctWwAeaKmvCRg/wmWOyGl2d3ckSVdFqzn3bCCnfp8rrG8r4WRVIZGhNIaZPUCB+LSqbuTD6VZBT2WEv4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009221227099003)(261009223027099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z25idVhvUFZIUUZhYnRMdkhpbVZhbUc5Z2VWWllJUVpRYU1VeUwzM2QyR2xJ?=
 =?utf-8?B?WitwOXRQVGhiOUtXY002b21YL0pnamFsTXBTTUxOeWJwUmYvOXU5NjBSc3VM?=
 =?utf-8?B?ZVVQL2d3TjNEMEFyQWlEOHM1SGRmbTZHcnlHVnBxTmFPa1E5TmlaUDJYVHlG?=
 =?utf-8?B?QUZRSlg0UUZCQTlhbmxpRHFOTGdQbnRkd2U0RlpvNVFsb0IrWTVhRjQ1SDFt?=
 =?utf-8?B?bXZEeFhGdkpVdnNXOEc1Y1NkSytRQTdJOUtiTmJCd0Z0VkJqWVhBVWxWNWhR?=
 =?utf-8?B?Q0svMGJ0QkdtY09kMmhuUVZrSmM3Y1pET0Rtb0xScUlZQnpzaXR5Uy8zSFBl?=
 =?utf-8?B?SU9pVzJrYlgwbENCa1NQMkpya1NTN3g5aXUxVDgwK0hmd201Y2FvaUR4Ky9q?=
 =?utf-8?B?eFNSOWlVM3JnUExRcHQ2eDVBMXlPb1pQckFPOUx1NkZBWW1iaENQdzA5dzlz?=
 =?utf-8?B?UVVwWk4yM1c3SkRFQ0pMVFJ0eW9CTzFzQ3NvYko0ZkN2Um05aGRiZjhReWNm?=
 =?utf-8?B?VVlQSFRTU1QwclhwMFZ6RHg5V1BOaGk3UUFZN0VGV3I5TGdkbWxTYnlzRWFG?=
 =?utf-8?B?b2hGelNXazZRbTNWQVVzUm4rTndmdVU4SHJrMERWZFBWSjJmS1VFRzh3WHk5?=
 =?utf-8?B?NGRzQThNMnd3Z0dGRWoweHMxV1lmV0ZrTEZCWXBFUDF6UEZVQzRJY0hveTNW?=
 =?utf-8?B?ckxqY0RkbHZHWFR1clFlV0h6WFcwVFJwSWMyNkVmMHJYMHpFbHNLMUluc3ZS?=
 =?utf-8?B?a3pzWm45aGhYZjM5OC9hb2kwaXo0RTNXbkY3L1BIekp3WDJJWkh5Zmo5cWR6?=
 =?utf-8?B?Y1dxSFFjeVBMVnNVMlhBamk0VFVKOEpVS0RnSE9ualBwVHp0K0VFZGJ6YUJw?=
 =?utf-8?B?Rm9adEd2NVkwd3lKNG1xb1V0WFNyWVdlZE84a1NURUpvdHIyQzk3djI2aGZE?=
 =?utf-8?B?aXExeVFJN2N3NjZ3bmMrcUNGSWlzVEhqVnVKSEVvY1FtQ1F6RThPTWtIQUdl?=
 =?utf-8?B?YlA1VVM1QXVhdnhENmdzMU1Kd0lPdElacGtPWnN4VjYxaEZDczVpNk0xc2xn?=
 =?utf-8?B?V2U4Y1RDanYvaXBPTi8zSkdVRWpHc0pRakc2WTZZVGIyYnU1TXV2Mng0cTln?=
 =?utf-8?B?R1UvYUozQjM4MXZiSW1jTHdORDYwMFhlSjVnaDJtdEtNaXFwNDRXWDNySk8r?=
 =?utf-8?B?NU9xZmQxbXhpRzhsMGtDZ2l1QWRVWlEzUTg4bEluV1pGZHhHR2V0VVpJMEY0?=
 =?utf-8?B?UEFucS9lWmtaZnYyM1RtM2VZVzVHSHN5UDJsdUppMEd1R1JyUFI2UFNkTDJJ?=
 =?utf-8?B?WStUS2ZodHF0ODBuWjJnZmdydE9JTUFiRVdYL3FvZEhwbG5yUXpDY3RqSno0?=
 =?utf-8?B?NGJXVDU3dlZycEZHR21oTXZYa3ZrbFovaHNlWHRrUVFoQVZwaUVoakZtS0tX?=
 =?utf-8?B?cEs4eHR0TXFIdU1vOGZsTWpqRm9QZTRGYlZxK21jT3VEV2J2MUdYd0Mwb2xG?=
 =?utf-8?B?N3prZng5VERzOWVQRVVxdHFZeUZ0MFF6d2tEZzNFUDFra0ttc21IR1l0dkQ4?=
 =?utf-8?B?UXV3NW85V1NQV1kvWDdLa3BYcDBMOGxBd3lqQWVLd2kva0lGS3NUUzkzekRZ?=
 =?utf-8?B?UFB0N1RRWWRBRFB3Y0hCOER5VG5YeWxrbzh0d3Z1RFZMNDlrNStGOXhuaHBi?=
 =?utf-8?B?cHova2hPcythZWxSeU9KbUdobjhnMGoybVBicDRkTHh6S1NQRGE2T0ZvR002?=
 =?utf-8?B?RWQ2cDIrSjF5S2tYa1RNZFJOUkUzMmM3QktwaklqaUs0R3ZZbkp6MjQreHhN?=
 =?utf-8?B?Nm9EdDVFUVJ0V2Q3SmJTbVZkTFkzbzNnc21ocWgyL0NabTczVGdWdnF6UEM2?=
 =?utf-8?B?SWUvQmlrMUtFMm5yN2g2NmdwdFcvZlZHUHBjWjFET0djWHF2Qy9mTmlNOTZJ?=
 =?utf-8?B?U2o0b0lQaVV2UkxtTEFmakNFeFFSWUpIZkVXVFo0WUtxSWU3YzlVMHVIRjJF?=
 =?utf-8?B?ampnUnRPL1IwZDVQY2lOeXlMdExSN3FBT0lIUmRNZFRhNm5vcmdic0dacEtG?=
 =?utf-8?B?dVhtZG9ldW9iKzhlTlpQR2U3TnlBMjk3MlpKVFR2emt0NmRBa2wxdk9IQWQ4?=
 =?utf-8?B?cWxQaXk3UzRTMVMrUkoyRUk4SHhaTWtXNVRMMWZQTGFQbDVMYjRLeXlaNGlm?=
 =?utf-8?B?VmY5bDhiK2RyTUhlTmpUUDVsSGZrM25xejlBNEhrV1BaNGpIdjFML2hzOXE0?=
 =?utf-8?B?bWxHZlN4SktKZ1JkeTNxOWxKTVZYbWlCNSs4NGpMTC9teHFJSDZpYUs4ajRI?=
 =?utf-8?Q?W4xYYEkUloM2rYOMWv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75bda7e7-f262-417a-dea6-08df4f950c92
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 10:22:49.3213 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CLPibWWd/nuTBkvF7GwS8PN5WBuyNKCYyc9t1G/muwC7EaQYcU/6rs+ug81poa6A
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB121967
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

On 11/30/26 21:41, Shahyan Soltani wrote:
> Commit a66aee8f3057 ("drm/amdgpu: get rid of amdgpu_drm_ioctl") removed
> the amdgpu IOCTL wrapper in favor of DRM upstream's IOCTL handler.
> Removing the wrapper allowed an amdgpu device to resume from BACO/BOCO
> mode only when required, however, it failed to account for DRM core
> IOCTL's which require the device to be active.
> 
> Add back the amdgpu_ioctl wrappers for both 64bit and 32bit systems but
> conditionally resume the GPU only if the IOCTL is not specified in the
> newly introduced amdgpu_ioctls_skip_resume[] list.
> 
> Fixes: a66aee8f3057 ("drm/amdgpu: get rid of amdgpu_drm_ioctl")

Maybe we should revert that one first.

Apart from that and the style issues Alex pointed out looks good to me as well.

Regards,
Christian.

> Suggested-by: Alex Deucher <alexander.deucher@amd.com>
> Signed-off-by: Shahyan Soltani <shahyan.soltani@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 102 +++++++++++++++++++++++-
>  drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h |   4 +
>  2 files changed, 104 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> index d2db20c172c6..5cfc857906fc 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
> @@ -3009,6 +3009,104 @@ static int amdgpu_drm_release(struct inode *inode, struct file *filp)
>  	return drm_release(inode, filp);
>  }
>  
> +/**
> + * amdgpu_ioctls_skip_resume[] - List of IOCTLs that do not require hardware access.
> + *
> + * This list needs to be maintained against the most recent DRM IOCTLs.
> + *
> + * If an IOCTL is specified within this list, a runtime reference will not be
> + * held for the IOCTL, preventing the GPU from being resumed upon entry.
> + *
> + * TODO: Add the remaining DRM IOCTLs which don't require hardware access.
> + */
> +static const bool amdgpu_ioctls_skip_resume[] = {
> +	/* DRM IOCTLs */
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_VERSION),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_GET_CLIENT),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPROPERTY),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETRESOURCES),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_LIST_LESSEES),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPLANE),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_OBJ_GETPROPERTIES),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_MODE_GETPROPBLOB),
> +	/* AMDGPU IOCTLs */
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_CREATE),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_CTX),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_VM),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_SCHED),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_BO_LIST),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_FENCE_TO_HANDLE),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_MMAP),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_WAIT_IDLE),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_CS),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_INFO),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_WAIT_CS),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_WAIT_FENCES),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_METADATA),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_VA),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_OP),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_USERPTR),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ_SIGNAL),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_USERQ_WAIT),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_GEM_LIST_HANDLES),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_PROC_OPTIONS),
> +	AMDGPU_IOCTL_SKIP_RESUME(DRM_IOCTL_AMDGPU_UALINK_HANDLE),
> +};
> +
> +long amdgpu_drm_ioctl(struct file *filp,
> +		      unsigned int cmd, unsigned long arg)
> +{
> +	struct drm_file *file_priv = filp->private_data;
> +	struct drm_device *dev;
> +	unsigned int nr = DRM_IOCTL_NR(cmd);
> +	bool pm_ref = nr >= ARRAY_SIZE(amdgpu_ioctls_skip_resume) ?
> +		      true : !amdgpu_ioctls_skip_resume[nr];
> +	long ret;
> +
> +	if (pm_ref) {
> +		dev = file_priv->minor->dev;
> +		ret = pm_runtime_resume_and_get(dev->dev);
> +		if (ret < 0)
> +			goto out;
> +	}
> +
> +	ret = drm_ioctl(filp, cmd, arg);
> +
> +	if (pm_ref)
> +		pm_runtime_put_autosuspend(dev->dev);
> +out:
> +	return ret;
> +}
> +
> +#ifdef CONFIG_COMPAT
> +static long amdgpu_kms_compat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
> +{
> +	struct drm_file *file_priv = filp->private_data;
> +	struct drm_device *dev;
> +	unsigned int nr = DRM_IOCTL_NR(cmd);
> +	bool pm_ref = nr >= ARRAY_SIZE(amdgpu_ioctls_skip_resume) ?
> +		      true : !amdgpu_ioctls_skip_resume[nr];
> +	long ret;
> +
> +	if (nr < DRM_COMMAND_BASE) {
> +		if (pm_ref) {
> +			dev = file_priv->minor->dev;
> +			ret = pm_runtime_resume_and_get(dev->dev);
> +			if (ret < 0)
> +				goto out;
> +		}
> +
> +		ret = drm_compat_ioctl(filp, cmd, arg);
> +		if (pm_ref)
> +			pm_runtime_put_autosuspend(dev->dev);
> +	} else
> +		ret = amdgpu_drm_ioctl(filp, cmd, arg);
> +out:
> +	return ret;
> +}
> +#endif
> +
>  static const struct dev_pm_ops amdgpu_pm_ops = {
>  	.prepare = pm_sleep_ptr(amdgpu_pmops_prepare),
>  	.complete = pm_sleep_ptr(amdgpu_pmops_complete),
> @@ -3041,12 +3139,12 @@ static const struct file_operations amdgpu_driver_kms_fops = {
>  	.open = drm_open,
>  	.flush = amdgpu_flush,
>  	.release = amdgpu_drm_release,
> -	.unlocked_ioctl = drm_ioctl,
> +	.unlocked_ioctl = amdgpu_drm_ioctl,
>  	.mmap = drm_gem_mmap,
>  	.poll = drm_poll,
>  	.read = drm_read,
>  #ifdef CONFIG_COMPAT
> -	.compat_ioctl = drm_compat_ioctl,
> +	.compat_ioctl = amdgpu_kms_compat_ioctl,
>  #endif
>  #ifdef CONFIG_PROC_FS
>  	.show_fdinfo = drm_show_fdinfo,
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
> index 6b06c0956e48..d213b3b420ed 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.h
> @@ -43,4 +43,8 @@
>  
>  extern const struct drm_driver amdgpu_partition_driver;
>  
> +#define AMDGPU_IOCTL_SKIP_RESUME(ioctl)	[DRM_IOCTL_NR(ioctl)] = true
> +
> +long amdgpu_drm_ioctl(struct file *filp,
> +		      unsigned int cmd, unsigned long arg);
>  #endif

