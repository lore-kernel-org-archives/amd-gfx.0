Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A73606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 16:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bXgy9w+e
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB11710E1B8;
	Tue, 15 Dec 2026 16:58:24 +0000 (UTC)
Received: from BYAPR05CU005.outbound.protection.outlook.com
 (mail-westusazon11010008.outbound.protection.outlook.com [52.101.85.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9570310E1B8
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 16:58:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xkLXRiFTODjefqW0OeiWNRkdfoZNFsim3MRCefQC4/0VLGWaTTkCu9CCBMtlcPo77ebqHpFyRIlR8fj5mdfPUjdZ1HA0+cgFHrB/22vUWSwF1V/lpftazPvAugmtNEcNSPZPLjgpdUNCQQt+Qrq+5SW6ttjAegoeG+A6oXnRQSD5Ehzq7727MKGa5bhUg4rkVt2EbbyJ+hJLx5yLZAUNgiZxk6ySMJKow4Ohn803bOJnGndE4nKUCehZSvRfGxipdEqOBzU9oVqZnkl2hJD5iM0wkqMjPUqYYRpLLYZZ88+PSvWckiOPAzsDZRxUhP0og+9y0OhT/JDJ/r8/XfQNKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pYqB4y8EaNMDRBu2wChoDquXTDNB1ASZA6zHt32s/6o=;
 b=fnxzhdFhl6V8pVuo6o6vjBQ+1xBDPhs/pBJ/JA6vlc1T5iYg2xrTY0q8jbOlMFofbcYp8/SnHfj7GMO+KEPrpdiqy+Q7uL/jOZGq+a+ZjINj/0P6/g5O6HvrQgBqCT0fP/v89H4inqEoCf79ejxRWccQSq1s5Vl2GBjTi8C6/DKOeMnJs4uq7/QQ02LqDrmJVNlx867GMboYypzUphTDXby45fkdIrpFTHxKwoyeM5ZAEWnWh10o6KQUnzzKNi/fIodvkAsX92M5jVHg6ViXsVOTqNrPNHUNpcYr30tiwG5lxOzbhxCS5X5X8x/vC6m3uowljHljgIn3w2eCZ6Oi4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pYqB4y8EaNMDRBu2wChoDquXTDNB1ASZA6zHt32s/6o=;
 b=bXgy9w+est1UK0wxEQ1d1RYL5+61UuAtcHZ7HO1D7Kz1CXK+yQq2lXHLP0QN8MYXLO0cBqUrjiksk3Xuy+EmM4dWGzauLQhhplG0PnEZTQMEUfcBipS7/SH5UcLWCHzfEAxD9qdHqcKU2Aml9VT7m/utlTOlTgdzAeQCeqzV0L0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5805.namprd12.prod.outlook.com (2603:10b6:510:1d1::13)
 by SJ2PR12MB8740.namprd12.prod.outlook.com (2603:10b6:a03:53f::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 16:58:10 +0000
Received: from PH7PR12MB5805.namprd12.prod.outlook.com
 ([fe80::35dc:5b7a:52da:c8f1]) by PH7PR12MB5805.namprd12.prod.outlook.com
 ([fe80::35dc:5b7a:52da:c8f1%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 16:58:10 +0000
Message-ID: <dda7826c-792c-498d-a0d1-0c43285b7952@amd.com>
Date: Tue, 15 Dec 2026 11:58:05 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 7/9] drm/amdgpu: wire NVE into IP discovery
To: Ruijing Dong <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Christian.Koenig@amd.com, alexander.deucher@amd.com, leo.liu@amd.com,
 Boyuan.Zhang@amd.com, David.Wu3@amd.com, yinjie.yao@amd.com
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-8-ruijing.dong@amd.com>
Content-Language: en-US
From: Benjamin Cheng <benjamin.cheng@amd.com>
In-Reply-To: <20261214162845.961970-8-ruijing.dong@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:86::15) To PH7PR12MB5805.namprd12.prod.outlook.com
 (2603:10b6:510:1d1::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5805:EE_|SJ2PR12MB8740:EE_
X-MS-Office365-Filtering-Correlation-Id: aff2d207-d779-4fa8-ba19-08df5acc9900
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261021121427099003|261026121527099003|261022075727099003|261021135927099003|261028144727099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: D6gomnaD44n/B0GwCPUi3wzeVTDFLZZGdj4WdLFOsJ51qvCAlwSEKOR5R0Qf1teWfVUq/O7nn0ueNopBGmce9f1/qCiqrR1HMuZp5NGdd+c73O+vbvuv9crRQQlq49t3k0DD75Yurr7LOz8flpbjhiARMi6xV4Y4NUW+M7lrnTRK10nHpIuO6V4IAm5JvjvY5ZbC/PqeutP1NKvQ+H2SN8KFnpRSlzcigfHYqP0s0/A5h2VDsYxP5HbgAL26wMK4ubZimDXWwmZgSeBx/IsMNDj4ZYgWT7iAiXG/cBX7QZXnIpLEdFuhFy6pKZQmTdRglGi6ojWTyPJONl0AcfANwIFW6svSDn0Ll/1x34znT9KqgruKZqGd0011Bs8VFkZlQXXcgLha/hr2k/wgKaB5kthdsUzujhgZZeoh/jA6Gq0Z/Jt8UPxX1a82ARDkUqisu4CzH7PSLGhaVznSt+tVp7u9ewy8IUIGEmXPrBXxMTD/alOeRLKFSLqON+7u0Ta/RdgOL5QEXkfXLrKDWVU0M85ROxRo53NEBf0jOwH7P6uEx6shNJmHHaQscFF983lrpPbZfXCaH0E+a8mTWgVsZpwezMiwjMvJilHguvCuR+zQLe5YdsWvubQYr8rk7HNMwz1y0f8ZoN168qU4o7/a5Ap4CAWw10+t9LridcT9kKQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5805.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021135927099003)(261028144727099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a25vNnh3TEJxYUlvWTNuRzJsK21QUWt1M3BIS3NJeE1FSDh6NlRJRk5jbWU2?=
 =?utf-8?B?UEZxeTg1anBmVTdkRzNvZmYzWitlOXpNWlZoZ2lkZXNFcGhRcGs5S0syZkRT?=
 =?utf-8?B?RlJLRkpFbUg0aCs4TFBFekxNaVRsZ05mdVBSYTFmbFFXRVg2M0dSaW83T1Ar?=
 =?utf-8?B?NVRyV01MaVpoMm8xc0RQM2RRYnpTRnlDUTRSd3FEb0szYVRrd0hObGNjNFk4?=
 =?utf-8?B?YjdVTGh5M3M4RFh5aTJtYllMb3k3K3cxQzBVVHA3RnZkWWFab0FrWlJLVjZG?=
 =?utf-8?B?VHJZUVlBREZTcitEd2ZVY1cyODZXOCtFbkgzZllKdENmQmJ4YmFEa3RCZ1g4?=
 =?utf-8?B?NmtLSmFFWmZXV0VORTdJcVpqVHN4N3VXdXFOdnc4M2ZsQWkrN1hMdENaend1?=
 =?utf-8?B?OVVwanhRQlpZcGNDYnJKbHFpZWJlWWxZcVZmbGV3b1lQL0Y3VC9iZGZSTEp4?=
 =?utf-8?B?eDVjbjBWd0RsNS9GUDkvaEtmWHhpZnJmZTYzVUZ6UDBlc3NsN2N2blYyZDJG?=
 =?utf-8?B?Z2Zrd096TnduN1JrUlAzajd6OGFWUGVTejU1VC9zQXA5Zzdac3p0ZTNiQWtp?=
 =?utf-8?B?RkRuZFpRMFlibHFhWFFEMEpQT1MzR1RRbWF4OU9LTU16QVJnQ1J1N0UxRHFw?=
 =?utf-8?B?VXM5cVNZYU1kTGVQZ2cxaUM4akZlNG9semRXUGJKNlE4YXo3NlQzam9pWVNv?=
 =?utf-8?B?YUQxTmFnUlNZaVdJaTE3RFEzSXhpNzZ5dlJtMGM5dzBJVlpGQWJDSDY0ZjVS?=
 =?utf-8?B?cUxmWndjSFNoNTdoUmVtZ1VkYVZObmlIWk1LZXBCZ3hDdFdiNVZjYms5SC85?=
 =?utf-8?B?VzBjcEdpSnprRVZaeXF3bFVROXluR0ZiOW1Fd095dnRSYzZQOFpaTG0rdEwr?=
 =?utf-8?B?SmNPVm8xeThhMGQ3RDNkN2prQVJFY0xMcjdvbGpLTHVyWndYb3dLOGQ4WEl1?=
 =?utf-8?B?SWozQ0t2Q1BNMUtRUk0zTjFHYThUaS9Kbi9DbCtMR0YxKzNWaGZMdjVicUlD?=
 =?utf-8?B?aVRmTEF1TFluaW53UDdkRi96b0JmN2dMQ0xUY0tyVFhrdjJRN0xhU2xyWnRB?=
 =?utf-8?B?MXJDUC85Y3lyNzJFSDlVUXNmclZYN0E5R1YwSzR2ZDhuTVpsTzdsZDhWNzNB?=
 =?utf-8?B?N0dVL2pOdG0zYTFMWFlnQVNvRWFoYUlVOFpiSUhTL2RrRUVNL1ZZeUtuTlZt?=
 =?utf-8?B?cWIrQmdtYzh1eUxlbGdnbVhENDZQd3d0UFNxcXJqV1Vua0QyOXhEb1NCRytK?=
 =?utf-8?B?VGRTdnFjU212R2Y4QU91TGVOeTU1SjNzV2hoUkhzRUVNdVEvNExSVmJmV0p2?=
 =?utf-8?B?SjViRVBYNDVpUkczL3M4Um5DL3VMa3RUQk44R0pLWnc4S3MvblF4NE11SGo2?=
 =?utf-8?B?N0p5VGl0d1NkUHEwVXlWSWx0eHNzVWRDWDBuSHVqTjNGMk5Ec3B5bjZYTUdt?=
 =?utf-8?B?VVYrSmQvN0FFekQyZEVBaGVscGVERGN6VDhLRVVlNlpBZVpHWHltQnorNVZ3?=
 =?utf-8?B?VVFwT3BRNEF2Q3I2U0pSS3hsWDk2MEZzTHRMNVZkT1krakNvQXVZZ3MvVXg1?=
 =?utf-8?B?cWcxOGxCVUhyL1h6YkRTckRQR0ZlMHU3NTVwUS9BbnpRMk5pRUlMVHNPbHZH?=
 =?utf-8?B?OUxkRkhjMitSSUhHVWxrOFFNZVoxMTE2M1dIbldjNDhFdkNGTzc2b01CZDBX?=
 =?utf-8?B?YS9UcTlGZDBXakRkNmU1U1lGNVFINnNWSEJWaGwzQVBHOXRhdEhDTDhmTWlY?=
 =?utf-8?B?Nm5tTCtoSUh6aEtVVzRyaXgvYkxaaWtHd3dYVlAyQk50NmhXd3I3ejJGTzdF?=
 =?utf-8?B?VTZ5ZDFna2R2MmwvZGpVUk1NLy9UWXdBVUhNQzJITlBnKzVDNmFoVVhiemtn?=
 =?utf-8?B?L2NmMW51Z1JIQ3hZZ0kwZzBHVlBkTEhadVBEN1pZWlcyRjNqMWZDdll3OStx?=
 =?utf-8?B?WkkwV3RNdnV2a0d1eS9OaWpUYTdZR2dlL3g2NFozbzRpMWJHK21KZjVYb2dB?=
 =?utf-8?B?S2F1ZmxzOGt6eUpsbm1BOEEwRUFrRzN4SXFhZnl2SG95dGhhcVNEajNBMnBX?=
 =?utf-8?B?LzUvRlQ1NklCYkF4OUtOY3BhSXhId3lWWGJGZkZwaHB1ZEtVMUR5eW15eXdT?=
 =?utf-8?B?WFhrc05JRW5WYzJ3eldyRjRpaHBhc1JzVllBRmhZWFlTT3I0SzRLcmloWlk1?=
 =?utf-8?B?NjQ1THZob21ZVy85TVpVQjQvbC93TnQ0NVpJZUVlMTdMalFkbi9IcW9GV2M2?=
 =?utf-8?B?aUl0Z3A3akJpNmxrZlpHdDIxb0ZHa2xFMUxiTGRST3VqUWdyQ25iemU2ZFJw?=
 =?utf-8?B?NkRPU0VvSmp3enBzS1pkT2FaZlY2SjBRSENBVXR4WGhSS0hyRkJaZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aff2d207-d779-4fa8-ba19-08df5acc9900
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5805.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:58:10.1264 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PceeouO0Jp3fpp+YQYIPct3HStVsKojWbSc19Jxc0RpM0L1dgIa6/lwBjpKLQuKlI+up3xIstlNaq8YjbOTLEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8740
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026-12-14 11:28, Ruijing Dong wrote:
> Detect the NVE hardware id during IP discovery, count NVE instances,
> and add the NVE v0.5 IP block for the detected IP version.
>
> Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
> Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
> ---
> v2:
> - drop the instance mask; no instance on an unknown version
>
>  drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 43 +++++++++++++++++++
>  1 file changed, 43 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> index fa734ace703b..9972806aed85 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> @@ -132,6 +132,7 @@
>  #include "jpeg_v5_0_1.h"
>  #include "jpeg_v5_0_2.h"
>  #include "jpeg_v5_3_0.h"
> +#include "nve_v0_5.h"

There are many definitions in this header that seem to be private to nve_v0_5. Putting them in the header file and including it here is polluting the namespace of this file and also is bound to cause redefinition errors when future NVE versions are added.

I would say to move the firmware communication definitions into a separate header that is only included in nve_v0_5.c.

This patch by itself is fine though, `Reviewed-by: Benjamin Cheng <benjamin.cheng@amd.com>`.

>  
>  #include "amdgpu_ras_mgr.h"
>  
> @@ -264,6 +265,7 @@ static const char *hw_id_names[HW_ID_MAX] = {
>  	[UMSCH_HWID]		= "UMSCH",
>  	[ATU_HWID]		= "ATU",
>  	[AIGC_HWID]		= "AIGC",
> +	[NVE_HWID]		= "NVE",
>  };
>  
>  static int hw_id_map[MAX_HWIP] = {
> @@ -297,6 +299,7 @@ static int hw_id_map[MAX_HWIP] = {
>  	[UMSCH_HWIP]	= UMSCH_HWID,
>  	[ISP_HWIP]	= ISP_HWID,
>  	[ATU_HWIP]	= ATU_HWID,
> +	[NVE_HWIP]	= NVE_HWID,
>  };
>  
>  static u32 amdgpu_discovery_get_config_memsize(struct amdgpu_device *adev)
> @@ -1958,6 +1961,17 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
>  						AMDGPU_MAX_LSDMA_INSTANCES);
>  			}
>  
> +			if (le16_to_cpu(ip->hw_id) == NVE_HWID) {
> +				if (adev->nve.num_inst <
> +				    AMDGPU_MAX_NVE_INSTANCES) {
> +					adev->nve.num_inst++;
> +				} else {
> +					dev_err(adev->dev, "Too many NVE instances: %d vs %d\n",
> +						adev->nve.num_inst + 1,
> +						AMDGPU_MAX_NVE_INSTANCES);
> +				}
> +			}
> +
>  			if (le16_to_cpu(ip->hw_id) == SDMA0_HWID ||
>  			    le16_to_cpu(ip->hw_id) == SDMA1_HWID ||
>  			    le16_to_cpu(ip->hw_id) == SDMA2_HWID ||
> @@ -3486,6 +3500,30 @@ static int amdgpu_discovery_set_ualink_ip_blocks(struct amdgpu_device *adev)
>  	return 0;
>  }
>  
> +static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *adev)
> +{
> +	u32 ver = amdgpu_ip_version(adev, NVE_HWIP, 0);
> +
> +	switch (ver) {
> +	case IP_VERSION(0, 5, 0):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_0_ip_block);
> +		break;
> +	case IP_VERSION(0, 5, 1):
> +		amdgpu_device_ip_block_add(adev, &nve_v0_5_1_ip_block);
> +		break;
> +	case 0:
> +		/* NVE not present on this ASIC */
> +		break;
> +	default:
> +		dev_warn(adev->dev,
> +			 "unknown nve ip version 0x%x, skipping\n", ver);
> +		adev->nve.num_inst = 0;
> +		break;
> +	}
> +
> +	return 0;
> +}
> +
>  int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>  {
>  	int r;
> @@ -4162,6 +4200,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_device *adev)
>  	r = amdgpu_discovery_set_ualink_ip_blocks(adev);
>  	if (r)
>  		return r;
> +
> +	r = amdgpu_discovery_set_nve_ip_blocks(adev);
> +	if (r)
> +		return r;
> +
>  	return 0;
>  }
>  
