Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A28B606A329
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 14:39:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=as47DdIX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E18B112B6D;
	Thu, 10 Dec 2026 14:39:38 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011053.outbound.protection.outlook.com [40.107.208.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5BA0D112B67
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 14:39:31 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aUWCOjMoSWvkbW0EPN05d6ErOjxHQnVKEGWSOua9XfQ7WxSvIfieqC8NH4+K29q6ClHqBO3gjJt5athosX0F1cL94UIAW+Be8jX4DIm76pjV55/Dwn875vOKdBSlwoGGrsYluImsMqLwaAJGl5ilwAjSyE4hBhbPzna/P2Qoiz4ijfyxfMTjToflvidGgifVPSARLjf8geQEkJCSULE18EpeejH8Vj4xYEI1/o3sJZsN91w6lKOCl41rAErZA/Bn0tjOtDrMQTiDu8iCsf2uCnzR4ZCiF/VlR8EdfG6nQIa9fub2n9kZ3qk5OIh8nLgPdvnqckWJSTmP4qM4t3y/Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mb3BwwmAcH10xuJeGEIj5QKfxC+d32Npqb7eomX5J1c=;
 b=feHbGI6pZTdagPGrBT0JCVV9v08XpGPnIfNIcDRNgQi45SZq6dIHgSDoZ1wRkKtuNI+cROheGmUq+Qclxnz8Lik+Bsrmt2t1BsqwzqCQXglKG44TyWYeCwmK+0RladXEMvBdo7v2ZooU0VrSUn9IJYxkWBkigX5HRggdw7yeLp0EvfpieLRsd9LE03w/50B0izaYRrJCLv80VTNSzIqSnZgS3G2Hs/FnuRqq0H5UWWmOD/JCgtw7as+ieC07x+o4AHs1oXBq0S8rak+E2DB3Im81PGKXfC4k5/pjU19XWmkGHbZlFsmx8ij8geXpjIGyYmEjsMz8DnSNAYz4lzzS7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mb3BwwmAcH10xuJeGEIj5QKfxC+d32Npqb7eomX5J1c=;
 b=as47DdIXlfXyIsLozxcw6Ag+V70VBI/ohrRcYsaHDmbgaLfP8IhclJduiO1IlLYEs9ER+nRYt9COvJNyF4k6ijBZMaR7ErTS1331dO7uLXrABWao21YWoIeWHsJVGU0frBmHrn3+TbZ3yaWEVFaKbdkGJNFfS80bVvdsLHYlfhA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5805.namprd12.prod.outlook.com (2603:10b6:510:1d1::13)
 by CY8PR12MB7684.namprd12.prod.outlook.com (2603:10b6:930:87::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:39:25 +0000
Received: from PH7PR12MB5805.namprd12.prod.outlook.com
 ([fe80::35dc:5b7a:52da:c8f1]) by PH7PR12MB5805.namprd12.prod.outlook.com
 ([fe80::35dc:5b7a:52da:c8f1%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 14:39:24 +0000
Message-ID: <2f965a0c-22a8-4520-90be-f83522bd2b90@amd.com>
Date: Thu, 10 Dec 2026 09:39:11 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
To: Ruijing Dong <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Christian.Koenig@amd.com, alexander.deucher@amd.com, leo.liu@amd.com,
 Boyuan.Zhang@amd.com, David.Wu3@amd.com, yinjie.yao@amd.com
References: <20261210042743.1253273-1-ruijing.dong@amd.com>
 <20261210042743.1253273-10-ruijing.dong@amd.com>
Content-Language: en-US
From: Benjamin Cheng <benjamin.cheng@amd.com>
In-Reply-To: <20261210042743.1253273-10-ruijing.dong@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0288.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6d::8) To PH7PR12MB5805.namprd12.prod.outlook.com
 (2603:10b6:510:1d1::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5805:EE_|CY8PR12MB7684:EE_
X-MS-Office365-Filtering-Correlation-Id: e3056856-acb9-4e8a-f081-08df56cb62b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|261021121427099003|10067099003|56012099006|261026140227099003|261102123227099003|261022115727099003|261028144727099003|261026121527099003|261022105027099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: FZSOmXfft/p28cB28rpwp3e9NvP+Um2C5CjxKdVZ8F2qkrXSQPGY6n9YHu+vuAarjMzTUR9xsOBS2nqIiCP15qhohiIiZJm6frTno2PjHUGszoAeGquRJsRrEYPeEZBLEXSAQAxcjryozSRysNlLcWSVL976MGZLW0jYsdfVX2X2bChSayIU/3AMUwLcoUBDGW8AZQomPZ4O0jMJSXUM0GNiKhIZkn+AIdGc15QZtpinRJntCWxLGbPHIYInN0B2MuOiapDLJvViJS7QcGOSPBLjtmMuMhlFXvvCGg4IkJvwKT8WbXMAP9KX/wNGYZ8UGvLSxTcVKjQmn/rEBCqyZ1EHvh1y6fJBofvHJJGWL2WigM/fHUnuETk+P0WawLc6Xc9TgxQUx2+/ncYx5Pt+NxF38YeVuOyP5kEok0qEVfqwRik8yD9aVOwa7zVaF/CWaJmdKFOwAsw0W0g9OFgLMg4XJdvK3vL35TTmSQY9GJzbbaBYzWR1ygOAXNudTgh/eMjSQV+XINlyYV+9V7N+BoozHoLwt5xiD8etzPJYFuzRoaRO/FN1h0ZTlqL2LzW8l3Nk644V8+p5jn01MNnvmqIVIDriySwMSMULeZBhk+X3fmpMEPxMdBKah2mLAZ8pk4/pmrM0lNQCZUUvujKo6VW7QuyHxfLSiDciTarnv54=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5805.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(261021121427099003)(10067099003)(56012099006)(261026140227099003)(261102123227099003)(261022115727099003)(261028144727099003)(261026121527099003)(261022105027099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RmdDcEptRk1JNzgrS0N3MWlkRGppckYveGQwSCtFQ1Z3NHJNWHo2Y2hhYStV?=
 =?utf-8?B?cDJEeC9jclNacmk2a3F1U0dCbVUzbjdIVi8wWGd6aXI5U2VYM3VZTnlrMERp?=
 =?utf-8?B?MWdxZTFjd1J4ZE1ZNEFTemtyTi90dDhSRUlpZkt3ZWE1VWZrdFlwa1NnZDU3?=
 =?utf-8?B?SjdMN2dPWUZnSFBiTHRlMkRHdU8wUG9FUm1iTE5XR1k0YVIyK0JNalUyMjJW?=
 =?utf-8?B?aWUrNHNFNS96ZjdnMWNnSWhFTzNpL0VrbDI0dlN4VjNqS2dNNnN4dHdqekZC?=
 =?utf-8?B?bmsybFJOZU52RzMzczQ5Rk1vN21jdUJuaUZVVy9WYml6M1ZucU1SYWMzNEI2?=
 =?utf-8?B?S01UUnNmYWJDODBjVVI3VXRhaGFWK3Q0aGR3VVlYUWJWUTJrRVgzSGRWQjdZ?=
 =?utf-8?B?ZEdGR3hwVE1QUFBiQ3hKckV1ZUc0Kzd4WmhyT2NnQUx1SG05Sm1SMW9nWVhp?=
 =?utf-8?B?VlBaTFEycjVIeVEyOU9YbjlKajJVREMxT2U0S1kvSFlCbkh2bjlmN0Nrdnk3?=
 =?utf-8?B?eStYcHR6K1hqZFU3VzdlUjlhamxnby95d2FBbmgwbkJXa3NTSWxhN0xyTVRV?=
 =?utf-8?B?WkVsclpNR1crQmh3bW9weGx3TmdXczh3clJPeE9tbklPUXVQdVMvQUZIN2N3?=
 =?utf-8?B?MFJrcTBjelBBUC8vN1M0Q3pJU0ZobnFQRTJMSklLbDdEZ2dTbVA1TUtkL01n?=
 =?utf-8?B?UkVrNjVpbEN4TjRiT0VRODVnTVdMSUJEczJlcmVHNWZvcksvR3V1eWpzMUFi?=
 =?utf-8?B?dkR6NUxScWdlNlNyY0gvcG16MlFzTTlCdWcvMEpBbFUwQjExL2xMQ1dpakI4?=
 =?utf-8?B?eTRYc3YrS0xHWW1kK1hUZjF0Qmd6RXF6WHpXYlNYNkM3SHVOZTIrRVg2eVZT?=
 =?utf-8?B?clFkR1FWN2hXRExveXJDaEIwazNFT0dPcFBTb1I3eDN5SkU1ekdEbUFzTTdG?=
 =?utf-8?B?S2FqN1lLdmZzV1h1aWk1cVpITG5TbzYyZjgzOVhtQTRrZDg3U0FCcTRZRzcv?=
 =?utf-8?B?VDZHb1VRRWt1TzQ4SzdjeHZZait3VnZwMU5PZ2NFa2ExYVdwV2hsWWdyOGZN?=
 =?utf-8?B?WkF6TGlndUFRZDJEYTNuRlJJaUxzNFRST2RzMFNsQWt4S2JYL0JMRldnOVU5?=
 =?utf-8?B?K0ZnRExFclRRaE13TFJCZWV4N1ptSTdPVkQ4bjBkdm13anpETm1TaHF4U1JJ?=
 =?utf-8?B?TUpFMWVVc2h6SkFidGJrK3NWNGZqdWNYV3h6L2ZKYjZRd2ExNWpEUjdLVFkv?=
 =?utf-8?B?OFVLZHBnc3l1cTJwUFlDUmdNYnZFRE9sVTcvVzFpN09ScERmZEZKRnBNRm0v?=
 =?utf-8?B?Wml5MFZjM2VYZEFPNWowMk5DNURUMjFDamFON0pQMWl1Y0FCYmZ2ck1iQ0Va?=
 =?utf-8?B?R1h4NlFWVTUwQUQ3elh6NEFsTGEwamRyNkRCZVZ6eVQvSUhqYWk0d2ZkbldS?=
 =?utf-8?B?V3UyRXZ1aFNEVTBpS3g3Rm1LQlJNVlAxTFdubmNNRVVQL3NDYVpNbG1HcVBs?=
 =?utf-8?B?WW14ZmJPRUpZaFBUZmcwYXJzQWk0bS8rcmFhSjNGUjd1OVMxczh4N2h6TkxQ?=
 =?utf-8?B?cHV5NEpXbkkwRGZBMkpyc2RIZU9TMFRYc2hKWURZUG9nR1ZPTit0YjN6bkpY?=
 =?utf-8?B?UXhSSkJHd2NyNm1YTnA5cmFSNnYyVkk2amtkRFJUV3hQM1BVRHROUkVOUmx4?=
 =?utf-8?B?MlJ3UXFnWmdRNDl5aE41TTJQcWNrMUJUM0tCenZkNWFRaTM2aHNpZ0xJdDZR?=
 =?utf-8?B?cjFpREdLbjJzOUpya29jQU5oeXpxMXB3cTdEbGZ2bklaaHBET1cwTE9NUFJJ?=
 =?utf-8?B?OUhKeWFPZnBOaWVLVjVVZTRhc3hxV0NNNXd3Q0RmWlRYUUhyU2dmeTJGSW9i?=
 =?utf-8?B?K1ZTS05NbldacnVzTThKZDN6THRoZDkwUExZZElsTmNKVHRwdmUraVJlYU53?=
 =?utf-8?B?aDBUdnpTZlVEMkduRk9tRElLRC92SzBESGJjd05JVmpSVUdDOUhPblRqeTNl?=
 =?utf-8?B?LzNTdk9DUlJDNm51eWF6MWRSdWYrencxNHViSzdkK3NrUEk4SmFwaG9sY1hM?=
 =?utf-8?B?a2h5eWxzWWNudUxwdDFDWnVqVWFwTkdjaS9SMkZuallJbkZzWkcrSE45V0pH?=
 =?utf-8?B?NXAwMWVnNWkwVTYzTXB2RGpoNEhqWG1NWFFNLzNOMGRMQnBHNzY0TkE2NlhD?=
 =?utf-8?B?Y21WMStoRkNTWXJBdTh0ajBxWVZDMWYzNUNPSSsrNUc1YlNvenVOTGNJTVZw?=
 =?utf-8?B?ZGFVdHhQMHRidUthbkd0MmpNM013S2wzcFppUmg5TWlqbThnYUNpRTVYS3pw?=
 =?utf-8?B?VUJkWm9iOVgxTFJVWjBMdGtmRXEyQVJDRHJwZktITVZkLzVtbnNTdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3056856-acb9-4e8a-f081-08df56cb62b4
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5805.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:39:24.6479 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CqcVlWrMroCgyHKMcyJcrlhoIalxshFb6gJL0FlzWu/5gTMdyRUTQMg/8fhExjxIjq/F+I1r9UkBdLI4zbDPbg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7684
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


On 2026-12-09 23:27, Ruijing Dong wrote:
> Report NVE through the INFO ioctl: map the NVE hardware ip types to
> the NVE IP block, count NVE rings and instances, expose the NVE IP
> discovery version, and add the AMDGPU_INFO_FW_NVE subquery for the
> firmware bundle and per-subsystem versions. Also report the NVE decode
> and encode codec limits through the video caps query.
>
> Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
> Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
> ---
> v2:
> - document the AMDGPU_INFO_FW_NVE indexes
>
>  drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 75 +++++++++++++++++++++++++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h |  1 +
>  drivers/gpu/drm/amd/amdgpu/soc21.c      | 36 ++++++++++++
>  include/uapi/drm/amdgpu_drm.h           |  2 +
>  4 files changed, 114 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> index 75cbe0d90bd1..8622cc65d577 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> @@ -209,6 +209,15 @@ static enum amd_ip_block_type
>  	case AMDGPU_HW_IP_VPE:
>  		type = AMD_IP_BLOCK_TYPE_VPE;
>  		break;
> +	case AMDGPU_HW_IP_NVE_DEC:
> +	case AMDGPU_HW_IP_NVE_ENC:
> +	case AMDGPU_HW_IP_NVE_JPEG:
> +	case AMDGPU_HW_IP_NVE_VPP:
> +	case AMDGPU_HW_IP_NVE_AES_0:
> +	case AMDGPU_HW_IP_NVE_AES_1:
> +	case AMDGPU_HW_IP_NVE_VPP_ML:
> +		type = AMD_IP_BLOCK_TYPE_NVE;
> +		break;
>  	default:
>  		type = AMD_IP_BLOCK_TYPE_NUM;
>  		break;
> @@ -234,6 +243,17 @@ static int amdgpu_firmware_info(struct drm_amdgpu_info_firmware *fw_info,
>  		fw_info->ver = adev->vcn.fw_version;
>  		fw_info->feature = 0;
>  		break;
> +	case AMDGPU_INFO_FW_NVE:
> +		if (!adev->nve.num_inst)
> +			return -EINVAL;
> +		if (query_fw->index == 0)
> +			fw_info->ver = adev->nve.fw_version;
> +		else if (query_fw->index <= NVE_SUB_SYSTEM__MAX)
> +			fw_info->ver = adev->nve.subsys[query_fw->index - 1].fw_version;
> +		else
> +			return -EINVAL;
> +		fw_info->feature = 0;
> +		break;
>  	case AMDGPU_INFO_FW_GMC:
>  		fw_info->ver = adev->gmc.fw_version;
>  		fw_info->feature = 0;
> @@ -586,6 +606,28 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
>  		ib_start_alignment = 256;
>  		ib_size_alignment = 4;
>  		break;
> +	case AMDGPU_HW_IP_NVE_DEC:
> +	case AMDGPU_HW_IP_NVE_ENC:
> +	case AMDGPU_HW_IP_NVE_JPEG:
> +	case AMDGPU_HW_IP_NVE_VPP:
> +	case AMDGPU_HW_IP_NVE_AES_0:
> +	case AMDGPU_HW_IP_NVE_AES_1:
> +	case AMDGPU_HW_IP_NVE_VPP_ML: {
> +		enum nve_queue_type qtype =
> +			amdgpu_nve_get_queue_type(info->query_hw_ip.type);
> +
> +		type = AMD_IP_BLOCK_TYPE_NVE;
> +		for (i = 0; i < adev->nve.num_inst; i++) {
> +			for (j = 0; j < adev->nve.inst[i].num_rings; j++)
> +				if (qtype == j &&
> +				    adev->nve.inst[i].ring[j].sched.ready &&
> +				    !adev->nve.inst[i].ring[j].no_user_submission)
> +					++num_rings;
> +		}
> +		ib_start_alignment = 256;
> +		ib_size_alignment = 64;
> +		break;
> +	}
>  	default:
>  		return -EINVAL;
>  	}
> @@ -628,6 +670,10 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
>  			result->ip_discovery_version =
>  				IP_VERSION_MAJ_MIN_REV(amdgpu_ip_version(adev, VPE_HWIP, 0));
>  			break;
> +		case AMD_IP_BLOCK_TYPE_NVE:
> +			result->ip_discovery_version =
> +				IP_VERSION_MAJ_MIN_REV(amdgpu_ip_version(adev, NVE_HWIP, 0));
> +			break;
>  		default:
>  			result->ip_discovery_version = 0;
>  			break;
> @@ -745,6 +791,12 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>  					return ret;
>  				count = hweight32(inst_mask);
>  				break;
> +			case AMD_IP_BLOCK_TYPE_NVE:
> +				ret = amdgpu_xcp_get_inst_details(xcp, AMDGPU_XCP_NVE, &inst_mask);
> +				if (ret)
> +					return ret;
> +				count = hweight32(inst_mask);
> +				break;
>  			default:
>  				return -EINVAL;
>  			}
> @@ -772,6 +824,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>  		case AMD_IP_BLOCK_TYPE_VPE:
>  			count = adev->vpe.num_instances;
>  			break;
> +		case AMD_IP_BLOCK_TYPE_NVE:
> +			count = adev->nve.num_inst;
> +			break;
>  		/* For all other IP block types not listed in the switch statement
>  		 * the ip status is valid here and the instance count is one.
>  		 */
> @@ -2024,6 +2079,26 @@ static int amdgpu_debugfs_firmware_info_show(struct seq_file *m, void *unused)
>  	seq_printf(m, "VCN feature version: %u, firmware version: 0x%08x\n",
>  		   fw_info.feature, fw_info.ver);
>  
> +	/* NVE */
> +	if (adev->nve.num_inst) {
> +		query_fw.fw_type = AMDGPU_INFO_FW_NVE;
> +		query_fw.index = 0;
> +		ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
> +		if (ret)
> +			return ret;
> +		seq_printf(m, "NVE feature version: %u, firmware version: 0x%08x\n",
> +			   fw_info.feature, fw_info.ver);
> +		for (i = 0; i < NVE_SUB_SYSTEM__MAX; i++) {
> +			query_fw.index = i + 1;
> +			ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
> +			if (ret)
> +				return ret;
> +			seq_printf(m, "NVE %s feature version: %u, firmware version: 0x%08x\n",
> +				   amdgpu_nve_get_subsys_name(i),
> +				   fw_info.feature, fw_info.ver);
> +		}
> +	}
> +
>  	/* DMCU */
>  	query_fw.fw_type = AMDGPU_INFO_FW_DMCU;
>  	ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
> index 2f595c221cf4..b40303e86108 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h
> @@ -52,6 +52,7 @@ enum AMDGPU_XCP_IP_BLOCK {
>  	AMDGPU_XCP_GFX,
>  	AMDGPU_XCP_SDMA,
>  	AMDGPU_XCP_VCN,
> +	AMDGPU_XCP_NVE,
>  	AMDGPU_XCP_MAX_BLOCKS
>  };
>  
> diff --git a/drivers/gpu/drm/amd/amdgpu/soc21.c b/drivers/gpu/drm/amd/amdgpu/soc21.c
> index 8b8847c30d51..afa4ccb08d64 100644
> --- a/drivers/gpu/drm/amd/amdgpu/soc21.c
> +++ b/drivers/gpu/drm/amd/amdgpu/soc21.c
> @@ -166,10 +166,46 @@ static const struct amdgpu_video_codecs vcn_5_3_0_video_codecs_decode_vcn0 = {
>          .codec_array = vcn_5_3_0_video_codecs_decode_array_vcn0,
>  };
>  
> +static const struct amdgpu_video_codec_info nve_v0_5_video_codecs_decode_array[] = {
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_MPEG4_AVC, 4096, 2160, 52)},
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_HEVC, 7680, 4320, 186)},
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_JPEG, 8192, 8192, 0)},
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_VP9, 7680, 4352, 0)},
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_AV1, 7680, 4352, 0)},
> +};
> +
> +static const struct amdgpu_video_codecs nve_v0_5_video_codecs_decode = {
> +	.codec_count = ARRAY_SIZE(nve_v0_5_video_codecs_decode_array),
> +	.codec_array = nve_v0_5_video_codecs_decode_array,
> +};
> +
> +/* NVE encode: AVC/HEVC/AV1 up to 4096x4096 */
> +static const struct amdgpu_video_codec_info nve_v0_5_video_codecs_encode_array[] = {
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_MPEG4_AVC, 4096, 4096, 0)},
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_HEVC, 4096, 4096, 0)},
> +	{codec_info_build(AMDGPU_INFO_VIDEO_CAPS_CODEC_IDX_AV1, 4096, 4096, 0)},
> +};
> +
> +static const struct amdgpu_video_codecs nve_v0_5_video_codecs_encode = {
> +	.codec_count = ARRAY_SIZE(nve_v0_5_video_codecs_encode_array),
> +	.codec_array = nve_v0_5_video_codecs_encode_array,
> +};
>  
>  static int soc21_query_video_codecs(struct amdgpu_device *adev, bool encode,
>  				 const struct amdgpu_video_codecs **codecs)
>  {
> +	if (adev->nve.num_inst) {
> +		switch (amdgpu_ip_version(adev, NVE_HWIP, 0)) {
> +		case IP_VERSION(0, 5, 0):
> +		case IP_VERSION(0, 5, 1):
> +			*codecs = encode ? &nve_v0_5_video_codecs_encode
> +					 : &nve_v0_5_video_codecs_decode;
> +			return 0;
> +		default:
> +			break;
> +		}
> +	}
> +
>  	if (adev->vcn.num_vcn_inst == hweight8(adev->vcn.harvest_config))
>  		return -EINVAL;
>  
> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.h
> index 002d85db0258..072f2bc15ccc 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -1193,6 +1193,8 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
>  	#define AMDGPU_INFO_FW_VPE		0x1c
>  	/* Subquery id: Query MP5 firmware version */
>  	#define AMDGPU_INFO_FW_MP5		0x1d
> +	/* Subquery id: Query NVE firmware version. Index 0: bundle; 1-4: DSS, ESS, VPP, SSS */

If the index is to be part of the uapi I think it should be defined explicitly. Otherwise userspace would access these with magic values.

> +	#define AMDGPU_INFO_FW_NVE		0x1e
>  
>  /* number of bytes moved for TTM migration */
>  #define AMDGPU_INFO_NUM_BYTES_MOVED		0x0f
