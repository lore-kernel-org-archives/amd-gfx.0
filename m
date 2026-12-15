Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0188606A324
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 11:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=f7pINfKO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9364110FE13;
	Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012041.outbound.protection.outlook.com [52.101.53.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37A6610E169
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 11:58:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IzhcQ8FguxZwsLocJcVRhzrThKxneNZtQcl4mrV0Y4AYKFzSb/7ClOcynXr9iq+Wk0HDEyhHas33RYB57CY/uot3YDGvt1CeOEKPFh/kaeHRhsQckCCEcpFc6AtxVnJkoTAzBU9nsdzhXgwPfNBMSJ27G35a04KYIwTZXdMVZaGvjOxvZ3q63f4haN9JWQmfQevTiB9znX5nOdlu7glSWFeLJG06iqAzWXcDLtvarQ+YVUocSR1jaI8EMFgZsuszKcf6B62QxmK8UmvKMhT6r53n9Zr3iUE26rNsvqa/s2/loRYYb+n2RcLhV6ZrcrLoB7gZBc9peBJ7BSGWBVdYug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r0PmUjq1YM7SVHiYDsFI512XLkbf2RIgqoVXZBzRP1M=;
 b=DZiq8z8BwBFgKUZKtQoerlVXn+QTFS+aQWaXKJtpG+DK7PqhXzSx2jfj+5TpU6eyMD6I+SvJ3U6dClJeReWzLrilcg5pW6CpSD+zDzTJIVFv5QdtLla2nUAwa+ACD6skHK6MwBQWMG49Sx6ImA91dpeFTUZg5AnX9re0FTtt2zEaNPzKNTp4bSuPAcpm4Fr8NfzAY+BTr2QZ1dPNCNkJ+Y3Z0Tv3EmNz9wCi7o1pStezJ1VSSBm7NfGME7VRjug1/1JEgY1TxEAs1twLc6XZYIhRDaHBTEUgE5mkejN9958UlF7W3KPbev9zim99mw6hOpMjVNWtmmo0scBK0VMKuw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=r0PmUjq1YM7SVHiYDsFI512XLkbf2RIgqoVXZBzRP1M=;
 b=f7pINfKOV1n2YpDJBKKG3AZHYtDs0NN4L1XEQfeX7XTEiJl3lLSmwJVPip2HEu8axm9hcZqQKrKI6jllB2vBnA16VjjplPdWUlss4y/+QKXs4dffw8DxbiyBbVrTv8eTZdh6YZ1d6RT/5XmVmCRX5N4FDJswD98259VMQDK82iU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by LV2PR12MB5992.namprd12.prod.outlook.com (2603:10b6:408:14e::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 11:58:00 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 11:58:00 +0000
Message-ID: <2376fea1-1037-43c6-96bf-f0c1ad691858@amd.com>
Date: Tue, 15 Dec 2026 17:27:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
To: Yifan Zhang <yifan1.zhang@amd.com>, bhelgaas@google.com,
 Alexander.Deucher@amd.com
Cc: amd-gfx@lists.freedesktop.org, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207082844.3937459-1-yifan1.zhang@amd.com>
Content-Language: en-US
From: "Lazar, Lijo" <lijo.lazar@amd.com>
In-Reply-To: <20261207082844.3937459-1-yifan1.zhang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0265.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f1::10) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|LV2PR12MB5992:EE_
X-MS-Office365-Filtering-Correlation-Id: 97b3cf36-90c9-4a13-433b-08df5aa2aa62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: wPqHyfcxwaOxipc9Efc0MghVqaLoQosHpM2MwOydNuagqe2oXxWcUGcIVjCzdgH6Ua+DGbD8sG4+6l1n9BSMJA05kKIZ9/3skVwN/MAJ/tbh7tvw+p6/2Vbu6XouDSGFYhOMdgiYANINoHcekD4aVtUgT51d2YeM8X5mh9uelgbZR+T7mE1jmSZmQqrbUINFtPzACMAaMYMsL4vrA6LWVbprWcBndxxaEfiY5s3DaimfPSgx5lYgluGbetMKaR+mENqO+AjwDNob2mwTSgGjVxhC5hkR+VK54DRZ3QsHocEuaGlXVCXMjoabb9WkHFVTILZlfT88z8p9yijmeHEyTTOlGyfWeRGXkDBAasrb6Mv+wW2N9yYhtzUa0H77zV9QhLxW6l9PBSy4lhbXzjyaJi2w5wpDbyIKGp42ZUScIQuUyHLreHV5m5bKqSibLvPT1BMP8CrfbL1sLSM3680164A6Ha4/+n0NizVsnTBtWOMzZAb+IQfDHpQNBO9n8OPNegrKQ/voDR/auawCt1obA8S9JJacUfwZMWV3FZUSgTX1N8hcMGx91b0uudXn0TddwKKoIDp2FlcKtpQs73W84EcG5xxWdymhgixQSmtnk4/JlXhtx3jbwhENKASMrwtwUAbcl8C5I/13gFFD8HB0o/dvEYQ+wdThIMSrNrp2yXo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFdpQmJhalE1c09QdS9jeEYzbm91ZWlRZXdVM2kzaEgrYzd1VUpoR1pWSFVO?=
 =?utf-8?B?M2NBZ2EvM0pjNnE2WmV2eU5ZSllUbFBCczAzN3RaQWZnUlBlaWx4WW5jUnF4?=
 =?utf-8?B?S2RJNWR6dDVxdUgraVBwM1dhVkppSjJ3ME8wODZEQ25QZk84NVFUQ3FNZjYy?=
 =?utf-8?B?bW1ZbmpDbHRMa2lCQzdwTVlRK3FCR2NFbXJCbkJ6Y0JnWnU2YUZmb2VtdFlj?=
 =?utf-8?B?YVRVRzdWS3VLeUF0eldCM01pRVdKQW84Q2JMZGc2MkZzSDdLZkhNanlzUjBL?=
 =?utf-8?B?bnFOcWl5U0xKMlN3S0lobWZ1ZlIwMEk2TjFJQnFPSzJQNzZiYzhFWGQyZkpT?=
 =?utf-8?B?TXJQdWNJS1RudG52eFVYcXRHNjBFMTFlRUVGbWl4c0RtTi9EUzc1Zkd6N2dH?=
 =?utf-8?B?TnNWSFF5b21vZnlwOG9MRWxQemZmYUVmM0JOaEh2UEEvNE5CM21tNlFBbm1N?=
 =?utf-8?B?ZHNTOHA4TUR6amxCWHBZeWpZNWRoTnRvWk5uUUhrV21GWDZzSFh5WmIrQS9R?=
 =?utf-8?B?alE3VUxNWEd2NTg4OEFUaWw5L3U1eWsxVUtLNlh3Rkd5VTlWRUFWa2tsbXgw?=
 =?utf-8?B?R1gvcHQxL3h3OTVVQ3ZZS0RlLzRRQjVnWXdXSC94TnlUNHkrK1d6SzZMT3N4?=
 =?utf-8?B?dWRMVnFEUWtZc2pMWm1Kb2lpTlBwSVRWNVhlUkhqdEVISitHZzVrelEzME5p?=
 =?utf-8?B?TjJ3RyszU0UzNU5IV3JncHpKNjJxK2pSY1hMWWJQN2x6SU9NOU5OM3kzYTFD?=
 =?utf-8?B?V293MUtJVHF3ZTBmbVozYnZtaHU4bWc2Y2xnS2NlWHdtUVhDblZlNWkyOW9P?=
 =?utf-8?B?S2JMSEdkaUJteGVRNCtUR3hiQk9xdERhbFZCOTRjRkdJQVRYbWhMa0Ftc0tp?=
 =?utf-8?B?TjBIQTJlYVUrSUVqd0ZWU3drSkNEbi9uU292N0lNOUV5NkdvUXZOM0hpZUFD?=
 =?utf-8?B?MnU5cWk4Q1NjYndNbUYwaEJwNXpKM25kRlJyRmY4ditDM0c4M0lrZHFVTmMv?=
 =?utf-8?B?TU9XT0tYekc4Z0VMdzNYZ0lJR2tqQ01hWGJSdkErMXowQ1N3RjlNU1VYMmcr?=
 =?utf-8?B?UGlhQUhacXorT2lyK2RGTDlaTFBPaVVzbm9hYWtobEttbUROOGlydmFKOVlP?=
 =?utf-8?B?RFZXY1k2cFFCNlBydEJoM2F4UEY5V0pDVWpPdllRcHFJdFo5ZkN0Y2hOWDI1?=
 =?utf-8?B?TWlFY2tKWUw3RGY1azl0Y2xQZTN1ejhLd05Wd3FucTNrYXJ3NWpaR3k2RGU5?=
 =?utf-8?B?MDhvczVDMkYxNy83eHJwM0lKeUV4S2FxTzgxN2xzdHJGdGdGS3EvNVBueWhP?=
 =?utf-8?B?LzdqOGlyUElUd0dqdEo4L25mRVBzejRuaDVScG5xZzlpVkZKdlBnUzRyNTlj?=
 =?utf-8?B?S3pEMDlSb05WV0VjVzZSZFBIZTJXZHZzQjlRa1JyRnVTZE5KRVcrUWtuL2ZF?=
 =?utf-8?B?N3pxU1p5ZHZHbTliSTdnWmtReFlaV21ETTJpRllSZjlyM0pTaTZIMEd5U0Yz?=
 =?utf-8?B?aW1mTFNMKzRWQldnT016UDVFMzA2azhlRUxWVC9wYWtyZlBubE8za3dua2lL?=
 =?utf-8?B?aTBLaDhnMFNHdVlHREdLNFN2UmVPN2taakZJQjRDeTdKYkxHMnlibmxHTkFP?=
 =?utf-8?B?TGp2Rk0wOW1aOGhiRDhCeVpjSXhwaUIyYlJuMVphejd3bitaNjgxMzlVWkZw?=
 =?utf-8?B?L1Yxa3Z2UVk4R1lOMTF5eW1CZ01EUWxITHBULzZUKy9Bb2tGRFllMjFNRS9C?=
 =?utf-8?B?UkU1OVJxdFRlR0NzSU5nbi80UmNuSmR3U2tiVTZpNklRWkIzd29DTjBJeUxo?=
 =?utf-8?B?bTgrTUtUVjhLbnJmdmVVN3hsOHQyVk1wWUN3S2ZQMVpnLzdvT3hyQWcrbE4x?=
 =?utf-8?B?c0RiYlh5dWlsNE4vK3ZFVmdjU3V2VDRQQ0tHbnBiWnc0RHF1bkYxYWtqMkdx?=
 =?utf-8?B?MS9ERjRiWVZzZ0x2dll2anZsRWdRRzFoWDNaYkRQYktNRS8yeDZsUlR6UE1X?=
 =?utf-8?B?ZlBkbWVaQVlQQUdZbGRWTEEwZkJNcFBuUFJzaEZybUd1Mkp0amxabldFc2Jl?=
 =?utf-8?B?Njg3SzRuSWJXbnlod2dLOXE1T0tXL0VwQk44REMxWDcrYlRMb0wweGptN3Bn?=
 =?utf-8?B?N1cvc2xpaHBBWTJKU3BDQmJ3UnJwcjdMaXZVR3dYQ2tIc1U2cVB6T0xYYzJx?=
 =?utf-8?B?NldGbk9jODZSZFh4M3BXbmUrT0J1eWx4dW5laGxTR1BieWdDQ2p2eFFLdFd2?=
 =?utf-8?B?Q1F4c1VPL0orcjU3WUdvN1VQY3pSNDZjOEFMMUhOb3NUaDlnNEg5SElBUlF6?=
 =?utf-8?Q?F6l5XwPivatK1F+AbT?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97b3cf36-90c9-4a13-433b-08df5aa2aa62
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 11:58:00.1435 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YGjmsEEWnj88AhiTieZOc7HrkUG10hPpaFfdLPKX8w+Xh0XWXl6pzNU20xlcaVep
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5992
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07-Dec-26 1:58 PM, Yifan Zhang wrote:
> The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock
> fast enough when the link above the switch upstream port [1002:1478]
> exits L1.  The link enters L1 whenever that port is in D3hot and exits
> it for any traffic, so putting the port into D3hot can hang the system.
> 

Can't this be worked around by disabling ASPM L1?

Thanks,
Lijo

> Do not put the port into D3 at runtime.  It can still runtime suspend:
> the PCI core then saves its config space and sets up wakeup as usual,
> but leaves it in D0. System suspend is not affected due to different
> power sequence and still uses D3.
> 
> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
> Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>   drivers/pci/quirks.c | 57 ++++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 57 insertions(+)
> 
> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
> index b09f27f7846f..b83f8c077544 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -2085,6 +2085,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0, quirk_ryzen_xhci_d3hot);
>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1, quirk_ryzen_xhci_d3hot);
>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1639, quirk_ryzen_xhci_d3hot);
>   
> +/*
> + * The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock fast
> + * enough when the link above the switch upstream port [1002:1478] exits L1.
> + * The link enters L1 whenever that port is in D3hot and exits it for any
> + * traffic, so putting the port into D3hot can hang the system.
> + *
> + * Do not put the port into D3 at runtime.  It can still runtime suspend: the
> + * PCI core then saves its config space and sets up wakeup as usual, but
> + * leaves it in D0.  System suspend is not affected and still uses D3.
> + *
> + * The switch has the same device ID on all Navi cards, so the affected ones
> + * are identified by the major and minor revision of the port, which are the
> + * upper and lower nibble of the PCI Revision ID.
> + */
> +#define AMD_NAVI_SWUS_REV_MAJOR		GENMASK(7, 4)
> +#define AMD_NAVI_SWUS_REV_MINOR		GENMASK(3, 0)
> +
> +static bool quirk_amd_gfx12_swus_match(struct pci_dev *pdev)
> +{
> +	u8 major = FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
> +	u8 minor = FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
> +
> +	/* gfx v12 sw.us revision id 2.4 - 2.5 */
> +	return major == 2 && minor >= 4 && minor <= 5;
> +}
> +
> +/* Only log that the quirk applies, the suspend fixup below handles the flag */
> +static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev)
> +{
> +	if (!quirk_amd_gfx12_swus_match(pdev))
> +		return;
> +
> +	pci_info(pdev,
> +		 "Switch upstream port (rev %lu.%lu), disabling runtime D3\n",
> +		 FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> +		 FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision));
> +}
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478, quirk_amd_gfx12_swus_no_d3);
> +
> +/*
> + * pci_fixup_suspend runs before the PCI core selects the power state, for
> + * runtime suspend as well as for system suspend.  Keep the port out of D3
> + * only for the former.
> + */
> +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
> +{
> +	if (!quirk_amd_gfx12_swus_match(pdev))
> +		return;
> +
> +	if (pm_suspend_in_progress())
> +		pdev->dev_flags &= ~PCI_DEV_FLAGS_NO_D3;
> +	else
> +		pdev->dev_flags |= PCI_DEV_FLAGS_NO_D3;
> +}
> +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
> +			  quirk_amd_gfx12_swus_suspend);
> +
>   #ifdef CONFIG_X86_IO_APIC
>   static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
>   {

