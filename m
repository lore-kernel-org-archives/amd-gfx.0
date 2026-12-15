Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68383606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 17:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=08srHsHW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A5311120ED;
	Tue, 15 Dec 2026 17:01:54 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012067.outbound.protection.outlook.com [52.101.53.67])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A19A1120ED
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 17:01:47 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gMRPMBbnPXG5YDEucplFGaUF46yjAZcfCW01FV4sGGqERmbCmi813GhhymQIC+nfniUucO+gvgCdG6ECQW1lRrdXJHiyPr0eCa9QdxhI/3FoOqBCtj0vmPZQK5ZrTDr1s6atAlFW8XFafqypoI4b4CYg71T+bUAk/x5MqjC0jNTfTV4uTtakPH3unMpg1gVpQwQmNOEmbBG1lYjK8Ckl+xfg9fCc4ymMku0emXQQI0GzRgrbuSxjTEC3phqUhW8YI6tbAPeoijVVkT1xruVM2olF0RrOhiPc/OOOk+SqQkKlXg06GKvmhoD8iS+j6vIrJZom09NS7J8KmPDfIRlj6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=59fSFiMqDk691n/tIc4X49mmQhbpw7IPlf083R7RUEc=;
 b=CvAZfumeIgbuDS2sJ8Fa/75WwmKhzWvmQ+0ESrFkeR+1eRs0UxtiiCzXLZ0FKGif2rhOkOzdqmDfrUxZZskHpMulEc+2P/zCRgE35RZaBtr7az0zaAIoih0wtYJeyNyKhpHGP4ggtY0ZC6sM9jw54Y/b5tWukuGIEBct7K63L79d7vL5QVF8eSlaczVxIXqr2t+kwu07KBwweISWQsA1bExi/9hkbyytfR4jaozKCwhm/gdr0lISV5rN6huBsEnJDIRGqkGtFU5wIF08B3hcKHvKtRM1PqsxvrtCyTjDE91fJuVXpaDztBfjBpIU1cEXHjRxt558tQP86prVGsD42w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=59fSFiMqDk691n/tIc4X49mmQhbpw7IPlf083R7RUEc=;
 b=08srHsHW75ssvA/VaGLUZ31ElcrcVl0UGCw/NGF2ZwTilz+O8pdyoOPOEAUBktTSKxILaYv+PNPYo3W2uRyZyj7TZDp1XqJEqH2VYwqlQ7SSFdncIe5gfvfx46+s53fDVWRXPNy4RBT9Akci7GAadZjvrJwLFCvItSDjtS6So6g=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5805.namprd12.prod.outlook.com (2603:10b6:510:1d1::13)
 by CH3PR12MB9145.namprd12.prod.outlook.com (2603:10b6:610:19b::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 17:01:19 +0000
Received: from PH7PR12MB5805.namprd12.prod.outlook.com
 ([fe80::35dc:5b7a:52da:c8f1]) by PH7PR12MB5805.namprd12.prod.outlook.com
 ([fe80::35dc:5b7a:52da:c8f1%3]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 17:01:19 +0000
Message-ID: <ed6dd3c8-c731-49ee-960a-004e5dab9cb8@amd.com>
Date: Tue, 15 Dec 2026 12:01:15 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 9/9] drm/amdgpu: expose NVE firmware version and
 hardware info
To: Ruijing Dong <ruijing.dong@amd.com>, amd-gfx@lists.freedesktop.org
Cc: Christian.Koenig@amd.com, alexander.deucher@amd.com, leo.liu@amd.com,
 Boyuan.Zhang@amd.com, David.Wu3@amd.com, yinjie.yao@amd.com
References: <20261214162845.961970-1-ruijing.dong@amd.com>
 <20261214162845.961970-10-ruijing.dong@amd.com>
Content-Language: en-US
From: Benjamin Cheng <benjamin.cheng@amd.com>
In-Reply-To: <20261214162845.961970-10-ruijing.dong@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0045.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:86::17) To PH7PR12MB5805.namprd12.prod.outlook.com
 (2603:10b6:510:1d1::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5805:EE_|CH3PR12MB9145:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a836491-5630-4875-d244-08df5acd09f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|6133799003|56012099006|11063799006|4143699003|10067099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: twTI9CznCQPXLwzzj7LRqgn7HiejGhPxZnCTLpUSrm+IDFtKhCa3QgVwj8TP4XdtatPR5XJTdMyb5KH06bmdCdPFOXc/GgxY6whNNvHmZKHP2UPpo/uBgfxCsUFy+5nRCBnDZcDxwiR72OPFOON0rov2Kg4YiwFpf1P8hnlnQknT/KtrE7mIve75VWVdv391IQuJd6HHikFZ+8SZ6vX/C5Qnu8EvRSgA/UZSZOoo45cV4KShn8k94lDBdgTuKrf71yzYVChONYQWx1+7tyK+jtOUDkXdrN0Yz5o3OHLHH9abvmTgheRDzkTuu6je2Xcpgz7n0vUnZCi0Zrl14cv79lzcC9vW5Mr8eUuFNIjqdPkjb+PMyWra+25gFWXKtr9MwJS02OIzWtpx4yNbUsYuu0XBAiKxhoppQYnTbC2VjGDZB03U++lCiDYcm1iF53FXcd3j8uxQBkDUJsczM/VyzYtFftKemRjHFo/PEE1Y9+NEUn9E4xrEJ39UV8IaQf8ffrvkfc1L2a1ziirmm/K6flc5HT9Ak0XjHs5Lotf3bdLdjnEp5oD9XCEoFPB+nfLcxmSW9XCGTjpGHd6zFEGsCpKsvvQxRXH+/HIOrC92eoWX+bL4ScH7hpC2TiN+K2jqd3CbSr+SLhmJop7fD1UdJSSS2bau6VUeaYrt1KVchOA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5805.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(6133799003)(56012099006)(11063799006)(4143699003)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFpmenN2eExGNzArR0l4aXNnS09tUmNrSFh1UklINzRHOU9QWEswSEwxOVBn?=
 =?utf-8?B?Vkl2Z3plU0dveXJPb3ZBZEhLTkhIZDBCWWlyQVhBYWV1bllFRDFaYzFlaUR6?=
 =?utf-8?B?Uko5VDNIbG9tcHBwZXI4ZDJweTFKcEtQdDJhNXE1R3EwbGRQMWdhcTVPOS9v?=
 =?utf-8?B?VnMwbmo3eHNXMmpBMHRHRmZDcllVZFBXbllsb0tiNmlENnR3Z08yYWJNYlpn?=
 =?utf-8?B?Z3FsNFVXSVl6OVBqWGQ4SmZ0QU84Ui9qZUdUY1NRWkkzdDZDTEtBV2JiN1U4?=
 =?utf-8?B?RW00aWRtVmNwY0o1U0xGWlFoU2dEemFYRlpvL1VlaVM2a05CSDg2TnJMdFIr?=
 =?utf-8?B?QnlIU0dOWVovRHRIZm1OM1UyN2ZrMjdyMWd5ZmFKcURoazhXN3FTc3A3U1NZ?=
 =?utf-8?B?Tll4ZHQvWTZMd0JNaFRnSFhrc1d3MExjTFpsYkU5c3g4TzFiR2x5cThJSmtw?=
 =?utf-8?B?a1lINmd1OTUyUGo0RFpjYkJsRG1rTVBvUXdRbDVVa0J1T0FUZ1p3QUtwRzI2?=
 =?utf-8?B?TzlUdFQrSm54WTdjMElJMDhsaGtXVkF2Z3RGTVNNcm5RdFdOU2RBMGRLS1M5?=
 =?utf-8?B?V2RBQlBNWTdDREo0cGdkYjROeUdzV0lPMTdJSmRmSE5GYlhvdXFWdWpMQTNv?=
 =?utf-8?B?MUFFTWlvV29WLzloSDNZcjVKZXVGVnplc2NOUm1ZV1pKemNOaWhmL0xPeEow?=
 =?utf-8?B?UndUUXdKMnFIYnhTcGZIYm03bmpsOWJ2ZjlZU2RMcGZNbjJpMVNiUGVnTGpR?=
 =?utf-8?B?MUhNcjFQc01CS0lhZWtwN0xHcnN1ME5Ma05HbW1qc0c4NklXUE93QWxITkor?=
 =?utf-8?B?MlRrMWJkLzA2V0VocTFwMVVBZk4rTGR1aVFEQ2xieVpEQ2Q5K2lVVTlXdm1Q?=
 =?utf-8?B?TEFaNmE4bjVDK1JqZTNqN0draUcvQVRRaVJnZEVSZEU0R3Q1WUpXOG1PcXpz?=
 =?utf-8?B?YUNJQ0NiT2dnYVBFS2RxenZyZ1owb2dzWndSZVE3dXFJTHRwSzIwYlZwWUc4?=
 =?utf-8?B?TWVXVWZFcU9hRnVnQU02UmYxazJjUm5kKzRJejNNZ1QyRXpQRXI3ancxaDZC?=
 =?utf-8?B?V0Q0WEtMeXltTXA4c3daSm1wNlZhUFRMVmRXVXVwZW9sTFFaZ0VVZUlNd1ZM?=
 =?utf-8?B?RkEzZ0RybnVHMTlmQ0UxVktJYmlBaUUwUUFRekE2L1VDcUwzTEdJMTBRSWtj?=
 =?utf-8?B?cUxZM3crOFpQVVNZTk01d21ra1pWbVdKcVZyN3kzQUFlOEJZM1VuOG01czE4?=
 =?utf-8?B?dDBBT1JVUTlRZzZRaE5ZZmRzRnk1eEhkNEpMZHM0bWxnbUdCR3FkckE4Zjcr?=
 =?utf-8?B?SDNwcjRUMDN1blA2dndnUVV1VGxpWDFlRHY3TDJjUGpGY09TWURSY3l1clh5?=
 =?utf-8?B?MmNQb2pmdjA1c0pzQzM5Rlp1a1FXak5oeEFGek4vOXNpOFBldy9FR3VNM0tP?=
 =?utf-8?B?V3owSnFHM2U2dnJ4Ny9KTWpqRnFWYVlFSDdoNmhKYVV6TFdyWXpZVVlIQmJn?=
 =?utf-8?B?dDNkQmg1SlZtM05pbE5tN3RpdXNZVmZlc1pTTHJBazljZUIyaC9IWVdVdFc2?=
 =?utf-8?B?Q3UyTHdlMXJvWjVtZkdTZzdyNXhZaFlQc3Q5QmpyY2RTYXZBSzg5WmJESU1G?=
 =?utf-8?B?UGpkWE5CdzZjNFBFdDR0VU1CaWgxcU54VVUraDkyeWxZWGwwaEpURVJwRU1i?=
 =?utf-8?B?RUJQbEZwMGhjRDBVNXczMUx3UWo2REhIbm5Zd2QrREVhaEJvVmtTOFJnc0I4?=
 =?utf-8?B?NXdxa1FpblhDcnA5Unc4ckZHTlUwWUNhbU12RUd4cE9lUkxJbW1kY0tWRThW?=
 =?utf-8?B?RW5qcHdSQVJvUEtQVHE1b2twM1ZoTitlcm1sMmNueC9yVFRIbEdpTlBVVFN1?=
 =?utf-8?B?OG5ML1NDanFYU1ZQMWgvYUpaeGFIa2J6VFFFaDdOajZjbVdRRHNlUnhqa0dl?=
 =?utf-8?B?bUNMOXJSdWxWbWlsbUFNM2tkRHZVTHZtc2wxQjVXZkFUbGdXR25ndW1lMVEx?=
 =?utf-8?B?UkpueTF0ZEp1ZFVicExrOGdPSHk0REJFb2c0NFZBNDhPQWxERXc5TWMxOXN4?=
 =?utf-8?B?N1orOGYxY1haNHJXaVM2SXdwemw4cWVERzBVbTcxYTF6bDUxNU1QS1NoODNz?=
 =?utf-8?B?MTVKZ1RaMCs1SXM5T01rL2NITkswazFmSk0yVW1tU2NwVzg1a2lqUFhxTmVu?=
 =?utf-8?B?L05YMGpVOHllalk4UE53UzRaNjFkTk95TWVLZk10NDZBVmxTRE4yQjluYk5r?=
 =?utf-8?B?VVRPL2RwT2xPK2pJUlBLV21hOU9MbnZpc3NKQ3d1QjBiUnJmY2d2WkdEZ01y?=
 =?utf-8?B?QVBMdUhnVXY3UnlDb2RNbXhRTVlSL1I1dStDVjF4T1luc2tEZ28vZz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a836491-5630-4875-d244-08df5acd09f1
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5805.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 17:01:19.3737 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9MhrkAsmEexWZm5nZXZ2Mh7yD6UNvCHzFuCsR99fk9QKKHa30BpBKO5lQDCewEFEhBiBwCkbIJncS8txJl8ePA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB9145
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
> Report NVE through the INFO ioctl: map the NVE hardware IP types to
> the NVE IP block, count the NVE rings and instances, expose the IP
> discovery version, and report the codec limits in the video caps query.
>
> Add the AMDGPU_INFO_FW_NVE subquery for the firmware bundle and the
> sub-system versions, with explicit AMDGPU_INFO_FW_NVE_INDEX_* values,
> and list them in the amdgpu_firmware_info debugfs file.
>
> Signed-off-by: David (Ming Qiang) Wu <David.Wu3@amd.com>
> Signed-off-by: Ruijing Dong <ruijing.dong@amd.com>
Reviewed-by: Benjamin Cheng <benjamin.cheng@amd.com>
> ---
> v3:
> - define AMDGPU_INFO_FW_NVE_INDEX_{BUNDLE,DSS,ESS,VPP,SSS} in the uapi
> - map them to the sub-systems explicitly in the INFO ioctl and in the
>   amdgpu_firmware_info debugfs listing
> v2:
> - document the AMDGPU_INFO_FW_NVE indexes
>
>  drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c | 95 +++++++++++++++++++++++++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_xcp.h |  1 +
>  drivers/gpu/drm/amd/amdgpu/soc21.c      | 36 ++++++++++
>  include/uapi/drm/amdgpu_drm.h           |  7 ++
>  4 files changed, 139 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_kms.c
> index 75cbe0d90bd1..d558be78a69d 100644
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
> @@ -217,6 +226,23 @@ static enum amd_ip_block_type
>  	return type;
>  }
>  
> +/* Map an AMDGPU_INFO_FW_NVE_INDEX_* sub-system index to the NVE sub-system. */
> +static int amdgpu_nve_fw_index_to_subsys(uint32_t index)
> +{
> +	switch (index) {
> +	case AMDGPU_INFO_FW_NVE_INDEX_DSS:
> +		return NVE_SUB_SYSTEM__DSS;
> +	case AMDGPU_INFO_FW_NVE_INDEX_ESS:
> +		return NVE_SUB_SYSTEM__ESS;
> +	case AMDGPU_INFO_FW_NVE_INDEX_VPP:
> +		return NVE_SUB_SYSTEM__VPP;
> +	case AMDGPU_INFO_FW_NVE_INDEX_SSS:
> +		return NVE_SUB_SYSTEM__SSS;
> +	default:
> +		return -EINVAL;
> +	}
> +}
> +
>  static int amdgpu_firmware_info(struct drm_amdgpu_info_firmware *fw_info,
>  				struct drm_amdgpu_query_fw *query_fw,
>  				struct amdgpu_device *adev)
> @@ -234,6 +260,20 @@ static int amdgpu_firmware_info(struct drm_amdgpu_info_firmware *fw_info,
>  		fw_info->ver = adev->vcn.fw_version;
>  		fw_info->feature = 0;
>  		break;
> +	case AMDGPU_INFO_FW_NVE:
> +		if (!adev->nve.num_inst)
> +			return -EINVAL;
> +		if (query_fw->index == AMDGPU_INFO_FW_NVE_INDEX_BUNDLE) {
> +			fw_info->ver = adev->nve.fw_version;
> +		} else {
> +			int sub = amdgpu_nve_fw_index_to_subsys(query_fw->index);
> +
> +			if (sub < 0)
> +				return -EINVAL;
> +			fw_info->ver = adev->nve.subsys[sub].fw_version;
> +		}
> +		fw_info->feature = 0;
> +		break;
>  	case AMDGPU_INFO_FW_GMC:
>  		fw_info->ver = adev->gmc.fw_version;
>  		fw_info->feature = 0;
> @@ -586,6 +626,28 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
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
> @@ -628,6 +690,10 @@ static int amdgpu_hw_ip_info(struct amdgpu_device *adev,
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
> @@ -745,6 +811,12 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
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
> @@ -772,6 +844,9 @@ int amdgpu_info_ioctl(struct drm_device *dev, void *data, struct drm_file *filp)
>  		case AMD_IP_BLOCK_TYPE_VPE:
>  			count = adev->vpe.num_instances;
>  			break;
> +		case AMD_IP_BLOCK_TYPE_NVE:
> +			count = adev->nve.num_inst;
> +			break;
>  		/* For all other IP block types not listed in the switch statement
>  		 * the ip status is valid here and the instance count is one.
>  		 */
> @@ -2024,6 +2099,26 @@ static int amdgpu_debugfs_firmware_info_show(struct seq_file *m, void *unused)
>  	seq_printf(m, "VCN feature version: %u, firmware version: 0x%08x\n",
>  		   fw_info.feature, fw_info.ver);
>  
> +	/* NVE */
> +	if (adev->nve.num_inst) {
> +		query_fw.fw_type = AMDGPU_INFO_FW_NVE;
> +		query_fw.index = AMDGPU_INFO_FW_NVE_INDEX_BUNDLE;
> +		ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
> +		if (ret)
> +			return ret;
> +		seq_printf(m, "NVE feature version: %u, firmware version: 0x%08x\n",
> +			   fw_info.feature, fw_info.ver);
> +		for (i = AMDGPU_INFO_FW_NVE_INDEX_DSS; i <= AMDGPU_INFO_FW_NVE_INDEX_SSS; i++) {
> +			query_fw.index = i;
> +			ret = amdgpu_firmware_info(&fw_info, &query_fw, adev);
> +			if (ret)
> +				return ret;
> +			seq_printf(m, "NVE %s feature version: %u, firmware version: 0x%08x\n",
> +				   amdgpu_nve_get_subsys_name(amdgpu_nve_fw_index_to_subsys(i)),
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
> index 002d85db0258..24a58219dea0 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -1193,6 +1193,13 @@ struct drm_amdgpu_cs_chunk_cp_gfx_shadow {
>  	#define AMDGPU_INFO_FW_VPE		0x1c
>  	/* Subquery id: Query MP5 firmware version */
>  	#define AMDGPU_INFO_FW_MP5		0x1d
> +	/* Subquery id: Query NVE firmware version. Index: AMDGPU_INFO_FW_NVE_INDEX_* */
> +	#define AMDGPU_INFO_FW_NVE		0x1e
> +	#define AMDGPU_INFO_FW_NVE_INDEX_BUNDLE	0
> +	#define AMDGPU_INFO_FW_NVE_INDEX_DSS	1
> +	#define AMDGPU_INFO_FW_NVE_INDEX_ESS	2
> +	#define AMDGPU_INFO_FW_NVE_INDEX_VPP	3
> +	#define AMDGPU_INFO_FW_NVE_INDEX_SSS	4
>  
>  /* number of bytes moved for TTM migration */
>  #define AMDGPU_INFO_NUM_BYTES_MOVED		0x0f
