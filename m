Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1ED606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 12:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=oE5THkNR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 605CC10EE71;
	Thu, 17 Dec 2026 12:25:03 +0000 (UTC)
Received: from CY3PR05CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11013060.outbound.protection.outlook.com
 [40.93.201.60])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EC5610EE71
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 12:24:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ifqJY9KiNN4o8S5byocyuq4BGQwd8UDTpJpwDLWM14/TyAdWflktenBG+13LaH0z1m0rxBe4onf4FQG+HJ6q+y00LK6lMyMAHmZpBl9xFI+L3uR/xSicNgwSSk6S8uHk/J5lcWdyvBUjZzGZFRppfbU6nImPpOunIdfyUegCpUfowat/FWFoc3S7N+We6tr4TI084FGfh3Q0SFxKp0tGKnVf7GNrAbQJ9lzt9uzL9cXtq5eeDYKJ9zEcvKyZ6nhB6uSNMpjSYDVDk0yDCwrADJyPgi0aX5hFqIvybckyxhBZt1k1nKqxsT/iEZiaiQNqQDrE1IQnkVcSrj4w1L6sWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rSMHeddbEFHzJcje80zn3L3ddfGZ52ei6L5OkTx+gQ0=;
 b=Q86OFQ3eaZV2yGpI8gaRgkkRtER0YiytWLpZYhKcjSsmIjU5jCk1zLOupCBXOU4cGxJtwC0oYcqHfApgMFMp1zhRCIP7H+SjJpVs2+YXIkNnJki6DtJC9Xet4Dw25wngsRlwKZEL9yD9TZHRxUMsZ/lM9yJ2pJh4kSwG7k5e1aSOSMturYNR/HudOdycvnXquudXpsfLVym+1RdHSzpnoewrosyDuOK0vv+hMwTbyrbick5LyfGRdSFXpNcf9+M1O4AV52qgvv9bH8v/ReUb3/Je+1WoEHYwkAwaZ60drhnecjK9iFh3G0SIh4wRoFunPbEMgqe1/0oTDZVBZNmNHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rSMHeddbEFHzJcje80zn3L3ddfGZ52ei6L5OkTx+gQ0=;
 b=oE5THkNRNioCY9ZDrsKedUrssLDL4wd4mLJvAbFSdrVTJ2fkhBKdj0fH6Yw+1PrPB+SBHqlDk7I9G0swuAoLtconknVFXGxa+6Istu3zfoNPmcPyBUQvmijgQDatu7J5d4UmE1G6YOvqLxeFE1Mbwt2jTY2hdQymrtKA8Kccnvc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by CYXPR12MB9339.namprd12.prod.outlook.com (2603:10b6:930:d5::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 12:24:53 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0688.015; Thu, 17 Dec 2026
 12:24:53 +0000
Message-ID: <180d4471-26b7-43fd-a2a2-53555b4084f9@amd.com>
Date: Thu, 17 Dec 2026 13:24:49 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] drm/amdgpu: force complete HW fences only after the
 engines are stopped
To: "Lazar, Lijo" <lijo.lazar@amd.com>,
 Dusica Milinkovic <Dusica.Milinkovic@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 Jesse Zhang <Jesse.Zhang@amd.com>
Cc: amd-gfx@lists.freedesktop.org
References: <20261215213404.26293-1-Dusica.Milinkovic@amd.com>
 <20261216165629.24811-1-Dusica.Milinkovic@amd.com>
 <8d623958-5940-4c75-aafd-f8084978c0a3@amd.com>
 <f9826661-9b49-480b-a0b5-521ea8556f92@amd.com>
 <03c336ae-8000-45a9-9a62-19c665e6356f@amd.com>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <03c336ae-8000-45a9-9a62-19c665e6356f@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR4P281CA0232.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e9::13) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|CYXPR12MB9339:EE_
X-MS-Office365-Filtering-Correlation-Id: 01ad7b4b-27bb-4c52-6346-08df5c38c08d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 6XvCzLdnIFHV0b5uL52t9pSAXpiLPt/c+Ng71DRz3K3g6DZmtONa6KDaowH7pyEVnTmbOx1F65nsu8X9VTr+46DUHG4daJOUufNMr49a5iBfvBcomMEVMLC5RLKDBrQnVYxIlyHRMEeFB92blf23bYQ5CmARMxqU6AUBgmQYxqY2+lZewsv7rNBfokdUDFNWJ9OVCryw7mnKiOqXVHfln9djjqAI7wXX+Z8tck5d/EF0wqc2c8WuXhf74O2ywkYIZXF9gkZ02jazs3WfA68JvuM1RF++QonZxVFY2n968VdcpPqw/5fuUOZN2SE8jDc5wiWk5/bZ9JyghL2Y6nSiaMZ8SoBv+Bw5jWtlh/C9uVruhVyeOdRhst3hZZnJeKKSWHWwsMpjlVf3Lder/+w2/FZdFWYJynBv/qNIqShpT/7QUqylhfNwaxFAalBhWDrqRg0Mm7U0a7wX5zgWdaESUhUClmt/DmtDQIZIfD4t/8bLA8TaJtwsqgtm5VF45xAti+tO80ffUvhBzB2t7L4SkLatxVcBmCHcMoswCpP+4V3C6ZaXiQ1uG8UF6rp7Qd80TfzbYemaw1DHRbbHwTz9nqkdXgpkg5NiGVdroGzv3kMZW7WpnSUZQYIORZv9VnL8slft4H89L5mndd1KN+dhVclHnY9K1sBtZYVKX2ACmUw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?M3FyT1lFSlV2d1U2eDZQZXV3N2xQdmluMHdPekZyVVUxKzdVMFo3bWNlaUJ3?=
 =?utf-8?B?T0hSSkNiblFmQUNENnlxQ0RkUnhMWXRUOEV5ZlNzTThkUTZKTmo3ZENnbnAv?=
 =?utf-8?B?RWxjOFZXeUN3NUZBbUdDdjR3d3dVcTRBTm9SUWdYaEQ3T05meFkxZ0tSRENx?=
 =?utf-8?B?TkJkbFhjU21PSnptN0pXRldFTU9JWDI5QUJCQ1dLWS9kUGd0bTVxTVRpSDZo?=
 =?utf-8?B?YVZPdDMzcGV1bWxvSmVDZUxUK3BVOG4rcjZnSHlSVzN6dlpnWHhDN2E1VHVw?=
 =?utf-8?B?K05HQjlZOFhtZW9lcEd3dHhYZ1d3aTNkWG1JUVpaOSsxOVgvblZzU0dKNTZs?=
 =?utf-8?B?ZGFTcUs2MDhGV3RJTnFLMnJPY3M4aUF0aUNuaW9ydjhhRDdOcUtPaFJXTDVR?=
 =?utf-8?B?U2NWUFVHNzB0VjdOeGJEa2NCWEhHQ0dHN25IZzN0RkxkR0tadzg5RXpFSGJh?=
 =?utf-8?B?L2JWcWVYMXJQazI0S1E4dmphU2U3TEY3Z1plUysweTUveVM3bmZicERMbnB1?=
 =?utf-8?B?V2w4akpxclVPQ2tqZVJ2cVpMYWNiQ2lXbmdxcUUwSkFSUG1waG9QUXBudmND?=
 =?utf-8?B?K0FCWGxSUDlOQ2d6UnNtS2pmeDEvUS9iQ0h0NG1Ba1JSUmwyZmlLeDBOYUFT?=
 =?utf-8?B?c2g2T0xIeWl3R0NPdW5OUXlWdWwwcTVDeDdLVWxJb0JNQ3dqOHJ6dHhlNm1H?=
 =?utf-8?B?OHJERVZtZzhmUGkwaWM3aEl3bm11TWlHOEtUOVU2czFQUmZXeG9iR1ZpeXNo?=
 =?utf-8?B?WFlkaDVJejRlU0o0eGtpZjh1VDNvZGF1bnRPcHJFS2VIaml1QStQT3c0LzBy?=
 =?utf-8?B?YlE5RmcxQThJQ1o0ZjJubysyYW1HMThzZWV1aGZhRFNBZDVGT2UrLytVTC9F?=
 =?utf-8?B?UXN1aFZ1TDVGb25JSGFEbG04dk5aSkdwbmlrMGVaQ0ljZG9mRzFweGpqTml6?=
 =?utf-8?B?dXAwd2VxUk1jc2x1amRuVHFIam9xNytPQ0paRVo2Y1piVGJSekNSSmdlUWtJ?=
 =?utf-8?B?OVdCdnZINzI3NkpjVUhXYmRQcWJvWFJQcVlHeUpuVkVVL1o2U24zQjNnUkRT?=
 =?utf-8?B?RmdTN1ptVzd1Q0lEWHNiVlphb0pBZkxzOHhTZ3lrakx2UVl0VFhIdHhDekxh?=
 =?utf-8?B?ZWVmNjdVdTlXbDA1WEIwNEk5alA5UTFqellTVkEyWXRWQlpaYTllV1lVSEFB?=
 =?utf-8?B?UTJaTnBMUFpQUnN0ci9DS1ZwbldEYlduQThNV3lVZEJTNzJwZWJ0dE1jM1RI?=
 =?utf-8?B?NGIzbm51ZVVpa21PS1VtZ2duejRnTmpGcnNET3dPd2g2N2tQNUxSdmhZdnR5?=
 =?utf-8?B?K0tiMWVMdzZDWXN1K1ZCMnA1S1VDY0wxTDFHdjRSNjBDdC9hQ3lXV2x6b1NZ?=
 =?utf-8?B?dXg1M1ppY1JhdThXaUxyWFBJeGx2OEhSZ2I5SmRNdFM2ODRWM2lBVnNaTzhu?=
 =?utf-8?B?U3BLcmxpUXV2bnRIbUZwc3dYYU9vbGxQbDRLL2RvT2lOandpVGcwM2p2bTNM?=
 =?utf-8?B?UWtuUkVWR1FPUVVHelorWjY5Ui9yZlFwbWIyM3kvdVVPSXZlRW9TckVqZk1i?=
 =?utf-8?B?eStVc2QrSlJncGxGZFNPVE9GcGJycjFMdGVYbWJWazl2TngrNkJoMkpTUjYr?=
 =?utf-8?B?WSs3eEZ6S29GOFZlZ0t2b1FVeUhkUG5ZVXh2QVEwMjVJUXBodWw1aGdjaVhp?=
 =?utf-8?B?KzQ0T2xra1BvOWgvaVdhOS93YmRJNzRLQlF6Nys4Y2J2dEhLMXJBak1wTWlH?=
 =?utf-8?B?eTBFYS93SVhkRGpFSmxsdlRxdmJBdVFDbnNiQ2VwYU1ZenhkRVlHZlUvaVpk?=
 =?utf-8?B?U0RJZVFQdXh1S1hISWJialVuVHhWc05TbUFSNi9HZ1g3RDVyQWdrc0Y5b092?=
 =?utf-8?B?bWViNjFoa1hmR3NvNk5ERDJlcUxCOHlvdzZxYnV1eXZMOWgxaUExK2pKYkxz?=
 =?utf-8?B?ZmJqcGsybXhjZHlMVXpiaTNHMmZWUXpHeE5mbEx6Y2cxYyt2TDhtYzJQM2JO?=
 =?utf-8?B?WXliamFKYlZCeDh1Y0ZONHp3SW1GVnZ2NEpRYmE4K2NFejUrb1VlbXZEVW96?=
 =?utf-8?B?SlJyZk96QjJBUWIzNlliWDlnUHliYktPVGRYMmJCRzhhL21NVG9QTzVyK3F2?=
 =?utf-8?B?eWE3UFJEeTVDRm5OdS9rZTZncHBxbWpaeThhNlBaZjQ0YmZmYit5MC95TnQ4?=
 =?utf-8?B?c2Z6OWNrTTNucVVGT3ZlVGs4QUVkK2dyNTVDSU5SQ0EyY0dmZjBtaUxJM2g4?=
 =?utf-8?B?RzFUZ2FweDMwK1FCdlBYcEYxYXVWZEYxVFdTOVR0Z2Z3d25EcUt6L3RGWWph?=
 =?utf-8?Q?YQ3YMweX0uDyTk3MOY?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01ad7b4b-27bb-4c52-6346-08df5c38c08d
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:24:53.0661 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W/lRoyAwq+NMQry7kDd9LGdea8+3ngGmfZ9qzYA1mILqqdPm1NGI039req/AbSjp
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9339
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 11:32, Lazar, Lijo wrote:
> On 17-Dec-26 3:23 PM, Christian König wrote:
>> On 12/17/26 06:06, Lazar, Lijo wrote:
>>> On 16-Dec-26 10:26 PM, Dusica Milinkovic wrote:
...
>>>> @@ -5820,8 +5823,10 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
>>>>        if (amdgpu_sriov_vf(adev)) {
>>>>              /* Bail out of reset early */
>>>> -        if (amdgpu_ras_is_rma(adev))
>>>> +        if (amdgpu_ras_is_rma(adev)) {
>>>> +            amdgpu_device_force_complete_fences(adev, reset_context, false);
>>>
>>> This looks like unnecessarily complicating things. In the current sequence -
>>>
>>> 1) scheduler is stopped, no more work is scheduled to the hardware.
>>> 2) Outstanding fences are force completed. Signals the waiting ones and software part is done. This completes the software side of it.
>>> 3) Hardware is suspended.
>>
>> *STOP* That is massively buggy!
>>
>> The fence can only be signaled *AFTER* the HW is suspended or otherwise we can run into random memory corruption.
> 
> In a reset context, there is no way to reliably say that hardware has suspended. A request to remove/prempt queues could fail if MES/MEC is hung. Work could still be running.
> 
> There is no guarantee that hardware behaves as intended till a reset is done. A better choice is to follow -
> 
> Software quiesce.
> Hardware quiesce (may or may not work as the device is wedged).
> Complete reset and recover hardware.
> Reconcile state

Once more: Absolutely clear NAK to that!

It's a hard and documented *must have* that DMA fence only signal *after* the driver has force stopped all operation.

If we can only guarantee that after the HW is resetted then we *must* do it this way.

This is documented in tons of different places all over the Linux kernel and I have not the slightest idea how somebody can get the idea that it is ok to do it in a different order.

There is no discussion whatsoever about that. This has been messed numerous times because people seem to ignore fundamentally documented HW driver behavior and locking order in the Linux kernel.

I think I need to escalate this through AMDs management to get this fixed for good.

Regards,
Christian.

> 
> Thanks,
> Lijo

