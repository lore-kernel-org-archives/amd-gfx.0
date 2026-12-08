Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D77D606A32F
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 06:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=CksUv+Zy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0E6D710E3E8;
	Tue,  8 Dec 2026 06:32:03 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012039.outbound.protection.outlook.com
 [40.93.195.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9BBE010E3C1;
 Tue,  8 Dec 2026 06:31:56 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k/ILT1rNe/Ym+BpoTsQZjfjLAVwldC2oAqeXELSRCOYyKHUl9nVNQJ80qSBmcW9Y2+Zvd+DVq8d4gOylUgyLwIdxjvfDMlKmfTbYemGEVDn+uhGvDC+Zx1uWF7Ge0UA/H60Fok0bryePOkdt5y8gp8o8lo8S2Rotpfh79p/R4cWGryG0nlJjO8GdRP8mLrjLbZVkGdu5Yhx/FPgr+DOjyoLLV4Epxui5V5e19oGz1XKw4gOHgwtskX2nhemjyDz9Mo7jHzTvQ0NCBO7joBs7nTEMp8YnV0q04l0nzz33xMhp1XkbGS3epcEOroJXW9SrtFULvJW0SGrFJcEVmlsnfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0H3CRWC354jHv8oN8Rit4ynFF/do9ID/gZrw3CK7JaI=;
 b=DPydxZfKZJsJ7NwnIXxCLkb0+hppqa+oQaX/Ym/Ff9y/nmR6PyddPe3NTODLqbeY3fwZNE/I7wjI1sce4wyvsKQJcNsDhe+jmTfqPMx/LEGV37stm/LeoPq7IhAMwFdqUwxj/+d6nRb/9IWLaZcqemGgVXGPiEOz6BBOIwAVsJETjDH143PZZ6wk+1W+KlD9fSDzm0rHNSg8UbPZLMMPVvUNtC07H9DcLKkzC7KVjc44R0IJWDCL/7TKef4BXGeaYFUsUTYMZMIYhydqkEJRYsImiEgFH4Veur+IMfUmeAK8CTp0rqC5mEhZbKzVT6OVop4VcI57W45m5qybMFiBLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0H3CRWC354jHv8oN8Rit4ynFF/do9ID/gZrw3CK7JaI=;
 b=CksUv+ZygRAZ3pXJuqgqDWL1mjvl0SXlsxfTJGSyxWE5T3WQaUDFNil+ll0jHpCUT1HDTa2FSjh4A10cvuuCeTAfQJRg4V8t5QTI4OCMiUE/H6b5zbLL8uWFHAINT/0zUACuJGEeBVwrsb/lQahQMvzc4lzmRIK/y9taC+zKjHc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18) by CY8PR12MB7266.namprd12.prod.outlook.com
 (2603:10b6:930:56::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:31:51 +0000
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af]) by IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:31:51 +0000
Message-ID: <a6b48f07-d00a-4e53-9536-86945f9eecd0@amd.com>
Date: Tue, 8 Dec 2026 14:31:42 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10
 (OMNI13B1) board configuration
To: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Mario Limonciello <superm1@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>, Hans de Goede <hansg@kernel.org>,
 =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Benjamin Chan <benjamin.chan@amd.com>, King Li <King.Li@amd.com>,
 Caspar Adriani <caspar.adriani@proton.me>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Arec Kao <arec.kao@intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 platform-driver-x86@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com>
 <20261103155313.114347-3-saif.elden.hatim@gmail.com>
 <aw84eTXIVXvRtVKy@kekkonen.localdomain>
 <20261206092859.29516-1-saif.elden.hatim@gmail.com>
Content-Language: en-US
From: Bin Du <Bin.Du@amd.com>
In-Reply-To: <20261206092859.29516-1-saif.elden.hatim@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2P153CA0012.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:140::15) To IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA4PR12MB663679:EE_|CY8PR12MB7266:EE_
X-MS-Office365-Filtering-Correlation-Id: 7aedcedd-ab2b-4255-9725-08df54f4f13d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|7416014|5023799004|4143699003|11063799006|261009223027099003|4133799003|22082099003|18002099003|56012099006|261102123227099003|10067099003|261021121427099003|261028144727099003|261026140227099003|261021123027099003|261026121527099003|261022075727099003|261022115727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: FN1SN883t1OohfoopLsntyHSGd0q39P28lBRnQkoIxpNBGI43E+VBk2lp/pddNjIgL5MyHU6pPSKZBrlpX3hMq0b8ckomVZLaYS10ULC30nDy/5hrsZHoRd+7nDbtCJnwwFPburFDza7BKIBXP/ncUK2cJ/yYl3NQyknB6yef2HmNnCPUOBFMLUJhN9xMaTPzQHZCLqk2kCwp4N5KQRQb2gz5TDeuwSuTkjYllGC9WwxZZ987zMCuf5UCmzoj/YuBYtZyi2Eeek3ZTVIYXAFJoMh2HwBQLoCiRcdRgyidxCjGWUV3e8UHIX4xyCDzWeH3EbFTYcoRRjPvOqQ7j2TeAl2qrGcCD/LZleeKLfbNol0uHq9vDpPUA6gOgzXU/WZMDEAlLdL6KVthieDVB9THKFuLN1CYKUFrSoJUuwTqzaflKlXERe3cU2/VALjdQt5Fz4WQ2IcFsUDq859aUiJnbXKIXvsuZcldbBPQmY+7DBO7yob4wg2GRzDyerv8ClGuEwNu/t6gAykHiOgiOR9MDT1uqA9lSAogrLbojpUHmFVNpWp3THCV2nMP+xVGS1xx/DR3oLiZioq3gHa7sUkHk2L5NSQqyamwpnVVGMINnyGCoGQLvkNI1MC1nbEqKbl
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA4PR12MB663679.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(5023799004)(4143699003)(11063799006)(261009223027099003)(4133799003)(22082099003)(18002099003)(56012099006)(261102123227099003)(10067099003)(261021121427099003)(261028144727099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022115727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RDBrUEsrVFd1UURrdE9lTHpxcDRQVGk3dUpmZXZxYkNsRE9WSlI1eDU1TFBG?=
 =?utf-8?B?L1dZNm9DaGJFNUM2K1prZlRlMFE3V1llVGJRMVFURzhaUXZhME9BVWljZ1JQ?=
 =?utf-8?B?LzlyUU9qalJNT1hlVUFsNVNRT25EMTdNQ1MyaHR5b0hPc2g0WnhDN2Z6dmYw?=
 =?utf-8?B?YmdaTTVPcmdadk1SS2VCeGZVOEdoTCtGaU0zU2tJVHoxaUcwK3FXWjYvTG9N?=
 =?utf-8?B?SW5sTkdzU1pEOUYrdlF5QXFibGpGN0RsOWQ2MEhEQWUvOG92R1FpaGN3dTla?=
 =?utf-8?B?MEFVU3pIWnI1QjFHUmR6SG1IRzVjanR6NFJ5UGsxSFJQVWh5REtKMDRBeEMr?=
 =?utf-8?B?T0t3OWlpdzk0S3FnM2x0dDR6ZTI1RzlzSFJTbk8vT0hNNitMVzlLRG5STGd3?=
 =?utf-8?B?cWxPemViWWNSR3NKZzM3TUZTMUsvSWpmNURQYXJ0d2ozdDdKTUZPeXNSU05K?=
 =?utf-8?B?UDNhbXJxV25SUXo4ZDVNVklYemV5aWpZbllUejRFNjArcWh6Q0dxdzFvUzdF?=
 =?utf-8?B?bDR5NnNhMHJLZm50VDAwMVFacm5TK2luUmFLdXgyZ2M1TDlNT1Z0NGhoa21j?=
 =?utf-8?B?dTFUck5sZlZtZnFaenNvWXV0NWtGbHZHbFdkVENCL2E1RjJpWGVjbUVFWFFX?=
 =?utf-8?B?RW52Q093RTQrb1ViU09QMXhEME9RUHdZQW5Rck5xaGM1QVhaMU5FYTNITnQx?=
 =?utf-8?B?cnBjSjJlM0ZSUW1ya1A1TmUybHZWZXdJRnpPbHZ1dlVKUnVDRGJqaW9ldjdG?=
 =?utf-8?B?OGtmeHdjSExiZzBlbnNqRStHSVlPUVNUbFYvUHZJREVRTzY2Wis5dWpTZG9H?=
 =?utf-8?B?UlZmcFlYNDkwUjdhSFhzbEoyYWlqbHI4S2V3WVJXMGs2eXlGN1R5ZHByRERz?=
 =?utf-8?B?dXJnMzJmbXBkblAvOTE0UCtqcmUxQTdWdUlnTktNZW1zRGxSSVdlSjdqTVhs?=
 =?utf-8?B?R0k2V1h1c0hkVEQ1WTkreEhpRjd5c053SWxtZ3lqSkVIRENhQ1p3bW8rWUtB?=
 =?utf-8?B?VU0xQnBvQVRMRC85eXM5OFowUElEK1dwQ3NGWlpjbHdMZFVxeEJqcTBwVGdJ?=
 =?utf-8?B?U3BneVordGtFOWlZdkY2YWozWmxlY0pZbWNRNFYzVG1pM2VGTllBOWRVUFgv?=
 =?utf-8?B?R0VEeUxRN1N1QWE2N2Y4UjdPKzcxRGtLKzdxRkFtcEtFczNSRVlmelJNU092?=
 =?utf-8?B?MWM2dEFZb3ZxcUJ4MXVvbUhIZG1ZbFhFWStzOXZFa2x2NW4rcWlGVWgvdDd4?=
 =?utf-8?B?dnE1b3dSdDVGM05nYkNQam1aNk14UWpqZzBNUDlQNU9NTEk0ZHZrbGZ0UVRS?=
 =?utf-8?B?R1l4VnFnMzE1TU8rZEx5a1B4cy9qaXp0VmVvWnUrVWJUbmh1Z3F1cTFrRThr?=
 =?utf-8?B?Skw0dDk2MmQ5dnRzWE5KbHJLaUdsM0tMN05VNGpYYStBOWl0MWFPKzNCcERo?=
 =?utf-8?B?aDFpODViYU5pNC84cWtJQ2hDQXV5TGtGMG5kU0ZoWDFSSTQ3bkluU1gwaUhX?=
 =?utf-8?B?OUNjMW9qMHFUdTVYYTVXODUyMHUvSXFnaUpXVEZ4VXZGdkkyTWh3WC9kQWc0?=
 =?utf-8?B?Qko5R2RhazA3d2d3R0l6ckV4dW15N0RmVVY3Wk1xZGVMYXBTeUkweFRvWVNz?=
 =?utf-8?B?OWlNWFZWUStFYm9TUmJwdWxUSnI5R0tocGpmcVJ4d01kb200a1ZLMkxFeTVo?=
 =?utf-8?B?bFU5NURoc3ZpSkFjOWp5ZmhwUnlwSjRXeDlHR1c0WTRNK3V3UkNyNTJJdmRB?=
 =?utf-8?B?N05yMFhlWmJwVVZvUVhwTjgrL3dmZEdTMHMzKzRMRXcwUjZBSWkzb2VmdkhE?=
 =?utf-8?B?RGo1S3B3cG9GQjlUaHZ0emJFYnMrT0g1bk1uY2ZXTkhJN1FmcnJCNUxYMnhC?=
 =?utf-8?B?NzZpR08vbXI3Rk1RWTZGdEd6dkxtV2JlZEE4dXlLZ2dMV1ZqeVdYaFBodzF6?=
 =?utf-8?B?aGtIMTRNODE4d0h6aFFoUFZDOWh2RjhqbGJGdTN6aXZuWkQyODhRTmRqdUQ0?=
 =?utf-8?B?S3prdWMyL3BmUUx1Tm9DWnZhR2N2WkxuWlBkODc3SnpBRjBvOEZUcFVldXFE?=
 =?utf-8?B?ajlPSy9Xa25lRitMRTF4dHdNY1VZeWRuZEFlSng3anRiQ3M4RXVnNjdpVy9h?=
 =?utf-8?B?YjJMRklVTXp2Y0YwZlBLdVBUbllYa3BjSW5UTjRLU0VYTzBzcGJqZ3gvZzdR?=
 =?utf-8?B?TkNkVWt1RmZLNm9IWERMYzhqeS81elN3aHBaTXBQV3RNZDNBczlDZ05mRkUz?=
 =?utf-8?B?dHMzSGhIWGllQ3pNakoyb0dPa1V3SkdkZjZ1blg1RGNBUVpqTHlFdXU4VE1F?=
 =?utf-8?Q?Di4kMVbpY4+8rCh6Rj?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7aedcedd-ab2b-4255-9725-08df54f4f13d
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB663679.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:31:50.9185 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sXGy4tCi8nplLeO9BVtmwen3DF1+7cHKCdQdIYMVeu3nczYFBq5b6OeaVQ6dmRQD
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7266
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
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sakari, Seifelden,

On 12/6/2026 5:28 PM, Seifelden Abdelmonem wrote:
> Hi Sakari,
> 
> On Tue, Dec 01, 2026 at 11:13:29PM +0200, Sakari Ailus wrote:
>> Just a question about the cameras with AMD ISP4 -- the isp4 driver in
>> upstream doesn't use sensor drivers, which would be consumers of this
>> information, at all. Is there an intention to change this?
> 

The current upstream ISP4 support is specific to the HP ZBook Ultra
G1a 14-inch Mobile Workstation PC with the OV05C10 sensor. The capture
driver does not use any host sensor driver, so this information has no
consumer today.

Yes, we intend to change this. Our long-term direction is to make the
ISP4 driver and firmware sensor-agnostic through integration with host
sensor drivers, which will consume this information. Until that work is
completed and upstreamed, we do not plan to add support for additional
platform/sensor combinations, including the GZ302EA with OV13B10.

> That is AMD's decision and I don't know their plans, so I'll leave the
> answer to Bin and Pratap. What I can say from the code and from this
> machine:
> 
> - Upstream, nothing reads the endpoint properties: the capture driver
>   does not parse the graph, and the ISP firmware sets up the sensor.
>   amd_isp4 registers the nodes and creates the sensor's I2C client,
>   and amdgpu looks up the "isp4" node for the capture device, so the
>   nodes themselves are what patch 3 depends on.
> - The clock, lane and link-frequency values only matter if a host
>   sensor driver binds. That is how my out-of-tree setup starts the
>   OV13B10, since the linux-firmware ISP image does not support it.
> - Pratap wrote in the GZ302 thread [1] that the sensor-agnostic driver
>   will still describe sensors in the amdgpu and amd_isp4 tables. If
>   that driver stays firmware-only, patch 1 can be dropped, and whether
>   the endpoint values in patch 2 are still wanted is up to you and AMD.
>   I am happy to respin either way.
> 
> Bin, Pratap: could you say which model the sensor-agnostic driver will
> use for sensors like this one?
> 
> [1] https://lore.kernel.org/all/lWYl1YJwDSh-q2Ew2f8b0BweQ4V-SUnPMSMurU5gT1LkqVdrmWFunj0sSgjC7m66bORBAD_jRCFTt1_ZOkotOMukY46rI4ayYbIfPQq4E9U=@proton.me/
> 

The planned solution will use host sensor drivers, as described above.

The OV13B10 RFC patches become relevant only once the sensor-agnostic
driver and firmware are available. They can be revisited when that
solution is ready for upstream submission.

Seifelden, thank you for your work on this and for offering to test.

Regards,
Bin

> Regards,
> Seifelden

