Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FBB606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 12:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rjJzfM+p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D55310E1D0;
	Tue, 15 Dec 2026 12:13:21 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012065.outbound.protection.outlook.com
 [40.93.195.65])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 167B410E200
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 12:13:15 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wH4y9IaMaJCiD/aT9mtFUvuA7FniUgPrEkzqmOSf6F1/ZBKerz/S8q3YV2wY/kE4Cz7y9MaA0/pW2WqgHTlY/b2DtBiKmoafurdlcBG69VDsMIkfWAYiKOrJFQvFD8otHOTTmdITvMseETRMyazzT4WmcITwejUQyixTEtGu3V82SxN91tWOQw7DqfEpQ+dw0Ew56tQlXrtEi67J2pKEuHAhgb7/MxlkHRVD6yMqkcVIhYZE3FagyAxRPJIAzMKUsfRwWwaxmC68YH4GqZhuT+SMLaeMBeFaBW7jbGwbUIPPCnaAz4pYTN7/x+vj6B1Ur0WE6ghMlv7dAzNei53r+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QZrtv0sS9H05vu1O1+WYUClu3bxu5YBoo5j/9IVanIE=;
 b=IavH6nkfWz2RBA/uayauNUAiK/6Jqjzv5RgpOESxPrUUwhsBJy1L8xdS+eckDLMtiq2otEFWaU+7SdM4sDRKMV0JQZGT/SNRPqii2dT3z1XnLM30wdpqz/TzukhzYINB2GcQMxJ95oRQXcxhCzra2WjHg3lPrrUZVDw0E2rQgVAR/42SidN/MkQyuHUS2rFJvcNPZ6XamWPDbXD85f9prIhPlp/eG8US1Oes/F0aLRNmA3rPpBDOQcD3bhbtbhfSAFOdiv1qEuuCWtzV5KZAj6bjLpBg88+q/6euRYYdLT7pbVDEaTCDqhGxfOyptGy9fenU5761J6dmQ2xDFofYJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QZrtv0sS9H05vu1O1+WYUClu3bxu5YBoo5j/9IVanIE=;
 b=rjJzfM+pp6yQBK/7RPHzNT+AUj2r6yJ/Oa9PbWh5bWkpzHhKgX/EfAQs9Qbyug4//HiMrnhxvEQe9IJxcvpCPe0xoPwhbhFb5MeMcH6/oql/qIamW0Vv3kU9oI+lBmLfDlMmjOu5+xeV8nzGzCG7p7PnHdECq5Q2KSsjUEZs1J0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA0PR12MB7091.namprd12.prod.outlook.com (2603:10b6:806:2d5::17)
 by CY1PR12MB9676.namprd12.prod.outlook.com (2603:10b6:930:104::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 12:13:11 +0000
Received: from SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc]) by SA0PR12MB7091.namprd12.prod.outlook.com
 ([fe80::ec33:1213:cfd8:63bc%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 12:13:11 +0000
Message-ID: <2879a801-f16b-4748-b907-a7fed6919612@amd.com>
Date: Tue, 15 Dec 2026 17:43:00 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
From: "Lazar, Lijo" <lijo.lazar@amd.com>
To: Yifan Zhang <yifan1.zhang@amd.com>, bhelgaas@google.com,
 Alexander.Deucher@amd.com
Cc: amd-gfx@lists.freedesktop.org, linux-pci@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207082844.3937459-1-yifan1.zhang@amd.com>
 <2376fea1-1037-43c6-96bf-f0c1ad691858@amd.com>
Content-Language: en-US
In-Reply-To: <2376fea1-1037-43c6-96bf-f0c1ad691858@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0229.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b1::9) To SA0PR12MB7091.namprd12.prod.outlook.com
 (2603:10b6:806:2d5::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA0PR12MB7091:EE_|CY1PR12MB9676:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ef623cd-41ba-4034-9d25-08df5aa4c9af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|56012099006|4143699003|11063799006|18002099003|22082099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: E3vB6JHI3/ncUcoFQxHD6aCgUwGt9l27MkrK+KIepZeBe5MpD2PGCDpL7exiDE8QTzzZjq2vbYHM8ze7b/xjU4GCX2/9ZkPtH6RPRKfgPrpVDjqDL/Wnyweep0r3RPQZhQjdBys+UraP7AlevbDkbplTYlDaG+zmhTdaNsY5YFuFY/NPVjRJ8CUzDiaw29mTEFSx9zPKZr/W4mmbXNm7i3Jg593pO27gX1nzwS2TKhbNZ3kA8Zzm8u1KNM2GCp/BMlyeHvlzVzDBZCbUNaq1SHtw89n/DFqMqewgsCX7dp1pB3QLlkLcEpFjSTjl4qJKpnhObK3bQKmvHEqrUIkqIcHe/9GhVETcmoFX71vZYVMYglsHBT6qZLQFCWvL/EuW/EGmhoqkRzTPedUdMF9T6yfkxqrHI4vIy+VLDpo6EdawrjmtLQybKNsntA9gSJZKdAbKmTlj5vfNgT0S/fHQLbcv62bnvqhQdrwYWGOkjPWBFQuHqr2EzQwVAtAusEAyRoGlFH8yGRznitF8ZZh0yCJm4L5/aL2W9Kc/wKsDsN8UnzgqeyN9fogEnA5QflsrzH6ICTKMjERjTvX5fQJpC9z7iFMyfOaxV++Yu2qB7VL6FJNP+jRRPg2wyCk7BUL4EPkc9BJN2AexygYTCpjUT08Qt7aHHINbYUXzYE9N4D8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA0PR12MB7091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NVpOMlR2b3o2MFlKbHQ0aGo3NlRES3BrWDBmbW5RZmErZWR0c2xydC9rWXlw?=
 =?utf-8?B?T0x6dXlTd0dqYXQxWnQvdkFPbncvZWZUTHIzMWRhRFJoTVpqY3pHejJIcnJ2?=
 =?utf-8?B?T0h3Tnc0RzROSkpnMnFNb1NhaTdMVWhlTUlKbjlSbmQwRnlzMTFEeEdKZnRT?=
 =?utf-8?B?THBZQ0FFVnBwbVI4Y09RQjRQeUFqMFJlMHc2SWdlNEFJODY1bWlUMmJZMHlB?=
 =?utf-8?B?Znh6VDUrTkxrTjllQVdNdXMveXBJT0dqWUxuUFg0WmxQUHdzVWgrWWptK2JU?=
 =?utf-8?B?WGR5eW41QkgvcC9QMU5sMGpWMzdnSzMyY0wvcWZOdXV5OWd2TllucjczZjE0?=
 =?utf-8?B?UGozL1JMZy9xaGhqbGVXUFRrT2E0Q0toZzI1bUMvc25SdjY5OVR0U2IzS3pj?=
 =?utf-8?B?alpYOW9IRWhaRUtQbkJmb2FEV3dVNWZtTDdTN0llRGZHODljZmJuMVFtYTVL?=
 =?utf-8?B?Vmd6ZEM4c2NMZHd5b3g5azVhTExWd3V4QU1sam9WUnVrTkFVbVIzSks0aDJm?=
 =?utf-8?B?NFUweDcrcjBRV0pTc1hYMFNaUmFQdzVwU1hiK20rL2RJdlZrNFJSQmdDTGtP?=
 =?utf-8?B?dndpRDUvWmtvRlZ4Y2ZGSkJOdGlTMDVQUUVpZ1E4UDZncnZlN29QbTZISy91?=
 =?utf-8?B?TWNrd0pLWlBHNTFJaW1GNHpkK2lNK2lYeU9XbUFST2x6d2JkN29IblRRSVA1?=
 =?utf-8?B?VFN2emxpOFNhRTVKMDBmOStuMVJWNGhWeHZ2NUVSWFlqOEE1blpIT2x0RGtq?=
 =?utf-8?B?ZWo0SzloYUo1bEo5cGVFNDRUdXNvN2ZzcHhFVEZ1Ym5jbDJVV1k4akdDWnB1?=
 =?utf-8?B?a2NLbmJmVHN0WjRMa1ZWalNzNnIwbEZaZ3lDa1ZObWUvZ1ZXTUdhMVpJV0ZG?=
 =?utf-8?B?V1Y0RkIxQTdkUUkrenBzQjhVb2pOOFBLdkdsRUlPejZqaHd6RTV0YnhQdGxB?=
 =?utf-8?B?RjFVZ1N5VlRLZjdacDY1bnFWN2VPTkdIdVFJdm5wNXZLN0ZuNVBlQ0tHTTA1?=
 =?utf-8?B?VitGeUFEOUFJczVQdmZCcjFWOXUxR0xHbzhwbWt2dzAxLy9nN2p4STltVU1n?=
 =?utf-8?B?b09WYXBYTEZYY2FBWHNGZ3J0dTNjTkdNOW9wQUF0SjRlbzlIbklkcThuaExz?=
 =?utf-8?B?Q1lySGNTTkR2d295NjZrckpIYWN3OFpqLzY5emFEdE9ieE85NXhhaXR5TzRP?=
 =?utf-8?B?SXduSzdFTmQ1RXhBRENPK1p0eG1NOHIvZ1pPenJHYUd1V3VDb3JmWURWcHBy?=
 =?utf-8?B?YjNBUEY0MUxHSnBVSjMzV3hxMmtDQ0xvZ21JaWNweG4vbXBId3NGTGIySUs5?=
 =?utf-8?B?eElQcVQ1ekdBVGNNRGZ4dURnRWdNR24ydHk0MWM5ejNsV0x0UjJFem5hdUNl?=
 =?utf-8?B?VTM0U3RoMzlqWXcyK3NIclJWOWxvUnVCOHNXcUR6N2VIVEsxZVdNMXVjVGg3?=
 =?utf-8?B?SktMMDFDaVlCSjFncnJUMmtOdmdDcllOKzhlVUl0OGhlWjRZaUJCdE1zdXZ1?=
 =?utf-8?B?N0daL1VaY3JoN2xmWTg4QVZCR3NBQjBOd01DU3l2VVkrOVhpV1JvcnJ0dUtt?=
 =?utf-8?B?NDFjVjlUVmQxVlozRGVZc0FEVFdDY0htVllpNEUwU280TmNRUFJyUFhPK2Fr?=
 =?utf-8?B?U1Ird0plRGg4ZzBnZm9CSk02a29xb0pPOTlLdUlsVHNDaTIwRWZOMFhORUNG?=
 =?utf-8?B?VkV3ZG12Q3IzRmxFbk9CY204Z1k5TU80UkcvZ0FESHl4ZGdsVS9vZi80N2Y0?=
 =?utf-8?B?UVN4QnZSekJWUU56RUNkb0hEcFdJZUw2elFwajlyRXdWQ1h4OWxGem5seWo3?=
 =?utf-8?B?T2hWNE5CRENLQVdzR1l0VDFkY0NCOVErUlRhWWlaQ0tDcm52MTNhRytYdWpW?=
 =?utf-8?B?djM4RzlwM3NRVTlwbG8zYXduWTBBYld6cGFpekpaeWNmYVF4czd5SHZRK0pC?=
 =?utf-8?B?cVFrNTVybkNlRll0N3ZvRTFFMUh0Y0VMd2FkMDJBYkptQnBIUzF4MVNDdHVv?=
 =?utf-8?B?SnJDV2phb1Zwam1VaVFCL3NOdXMyQ3MzNUZWc2Y3V1l3aDNNdnlTTURtaU0v?=
 =?utf-8?B?N1ZYS3hkR1dSVGp2RU12a01LOHdRT3RCU2JlcWFQS294dkxnM2RGWm16emt6?=
 =?utf-8?B?OGxWM2REY25WNGZZc3Y5N29wZmlaeGhzdzdidkZ6NWxEaWU1NVVOYXp2QWVP?=
 =?utf-8?B?TTVxOWdDZDliS2dwbzJ0NzNkZUhUMlRQMXFzNTIrWGwvck41UXBIMWxkeGxY?=
 =?utf-8?B?SnBxSWlDZGpPU042RTJrR0ovbjkxcDV4dVRBaEtsZDF3d0pqem0xMHNKTXhv?=
 =?utf-8?Q?IiAfqfMSlnD0WuDSqV?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ef623cd-41ba-4034-9d25-08df5aa4c9af
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB7091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:13:11.6097 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 72/qKiGtt14JV3xHprfQ9mnpkPHElli1ip2dz4X27pn3MSlOdUQW3qNDl7K/Zdoy
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY1PR12MB9676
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



On 15-Dec-26 5:27 PM, Lazar, Lijo wrote:
> 
> 
> On 07-Dec-26 1:58 PM, Yifan Zhang wrote:
>> The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock
>> fast enough when the link above the switch upstream port [1002:1478]
>> exits L1.  The link enters L1 whenever that port is in D3hot and exits
>> it for any traffic, so putting the port into D3hot can hang the system.
>>
> 
> Can't this be worked around by disabling ASPM L1?
> 

Never mind, seeing L1 as a required condition for D3 entry.

Thanks,
Lijo

> Thanks,
> Lijo
> 
>> Do not put the port into D3 at runtime.  It can still runtime suspend:
>> the PCI core then saves its config space and sets up wakeup as usual,
>> but leaves it in D0. System suspend is not affected due to different
>> power sequence and still uses D3.
>>
>> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
>> Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
>> ---
>>   drivers/pci/quirks.c | 57 ++++++++++++++++++++++++++++++++++++++++++++
>>   1 file changed, 57 insertions(+)
>>
>> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
>> index b09f27f7846f..b83f8c077544 100644
>> --- a/drivers/pci/quirks.c
>> +++ b/drivers/pci/quirks.c
>> @@ -2085,6 +2085,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 
>> 0x15e0, quirk_ryzen_xhci_d3hot);
>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1, 
>> quirk_ryzen_xhci_d3hot);
>>   DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x1639, 
>> quirk_ryzen_xhci_d3hot);
>> +/*
>> + * The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot 
>> lock fast
>> + * enough when the link above the switch upstream port [1002:1478] 
>> exits L1.
>> + * The link enters L1 whenever that port is in D3hot and exits it for 
>> any
>> + * traffic, so putting the port into D3hot can hang the system.
>> + *
>> + * Do not put the port into D3 at runtime.  It can still runtime 
>> suspend: the
>> + * PCI core then saves its config space and sets up wakeup as usual, but
>> + * leaves it in D0.  System suspend is not affected and still uses D3.
>> + *
>> + * The switch has the same device ID on all Navi cards, so the 
>> affected ones
>> + * are identified by the major and minor revision of the port, which 
>> are the
>> + * upper and lower nibble of the PCI Revision ID.
>> + */
>> +#define AMD_NAVI_SWUS_REV_MAJOR        GENMASK(7, 4)
>> +#define AMD_NAVI_SWUS_REV_MINOR        GENMASK(3, 0)
>> +
>> +static bool quirk_amd_gfx12_swus_match(struct pci_dev *pdev)
>> +{
>> +    u8 major = FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
>> +    u8 minor = FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
>> +
>> +    /* gfx v12 sw.us revision id 2.4 - 2.5 */
>> +    return major == 2 && minor >= 4 && minor <= 5;
>> +}
>> +
>> +/* Only log that the quirk applies, the suspend fixup below handles 
>> the flag */
>> +static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev)
>> +{
>> +    if (!quirk_amd_gfx12_swus_match(pdev))
>> +        return;
>> +
>> +    pci_info(pdev,
>> +         "Switch upstream port (rev %lu.%lu), disabling runtime D3\n",
>> +         FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
>> +         FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision));
>> +}
>> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478, 
>> quirk_amd_gfx12_swus_no_d3);
>> +
>> +/*
>> + * pci_fixup_suspend runs before the PCI core selects the power 
>> state, for
>> + * runtime suspend as well as for system suspend.  Keep the port out 
>> of D3
>> + * only for the former.
>> + */
>> +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev)
>> +{
>> +    if (!quirk_amd_gfx12_swus_match(pdev))
>> +        return;
>> +
>> +    if (pm_suspend_in_progress())
>> +        pdev->dev_flags &= ~PCI_DEV_FLAGS_NO_D3;
>> +    else
>> +        pdev->dev_flags |= PCI_DEV_FLAGS_NO_D3;
>> +}
>> +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
>> +              quirk_amd_gfx12_swus_suspend);
>> +
>>   #ifdef CONFIG_X86_IO_APIC
>>   static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
>>   {
> 

