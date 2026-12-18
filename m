Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3337606A33F
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 12:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=nMvxVkBu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55ED5113696;
	Fri, 18 Dec 2026 12:49:20 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011030.outbound.protection.outlook.com [40.107.208.30])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3987610E230
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 12:49:13 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sLtTyCyDdZpqkRBfksFjwT+5c6Q0BqpeUh51mguHSFGFpz9I0T8Q8iwdfuEYESM4Jp611o8ghG4zhMCgE7QqnR+pSV8MEOmf3UMrwWfY8mYnxgOn8DfKPDHsOzX9NR8PlAbBvQ6BwqrD8qHPbZa2RvKFzhgUzcnbJChO2bLcrc88K24bsC1nIMMvElWYWwkqebXccdrkWmRXyo1ugDPBIIYXEt34fX4Jdvs7hgQgo8Y5IbWdR3CbvJHOfIAc2iGqMQmczgUjfZLCvdbhLn6pkY69TJqNsEA8i8bY97QRMSTBtPvVgBk6SqsFkkBChJYuD8OqQMWVh3x1IWu2od4X5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5c7triDpRimuo986JL+x63M/IxqYnoHjBIlTPBUC/P8=;
 b=nGT0DLMRD8iAz0Urt9cIYWNn+nlObUGZxnHQ/SROLTve6MDvehAgCzI2Gu0ovwyWj70Ad7RFrbBxN2VzcnbwS9inzP50UCp9czWJp7XmNBRP/u+ru+2fhRgzCgCzHQfJDtCfmHOuECQMClRR7dOZQgvsq33UBEVHm/sI16GO6xRW2483SJaFgNf5JmvIPsxoaUa2x2OVsV6gHLOD2y1kaFmJebGWwSY+V4egxChZvR5QZG2b3kqzPlXmMSM4ll7pld4FbYs/H2uO5FuEOcvNF8m6su3P51TcOGhzNCFcahXqpv+OBl0pOxiKyy3sSZ11RHt2pPZezlIlt9894EbzWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5c7triDpRimuo986JL+x63M/IxqYnoHjBIlTPBUC/P8=;
 b=nMvxVkBue4p7EcFQLAGcMU4nJ5Ct06hCg8nqFra9x3E7aPblaNNF5KRhCJlD/Iu2NruAp8a2QWEtK6jOPxYDSdG6Cqu+j2jiuU3eIQEcNc5/Dvn3u+cmYr1rNT93PqNYHmHIzKNy8c9+9XNBhc7RwJajZ5G4FWcOl8raSTBVvQY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from PH7PR12MB5685.namprd12.prod.outlook.com (2603:10b6:510:13c::22)
 by LV3PR12MB9332.namprd12.prod.outlook.com (2603:10b6:408:20f::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 12:49:09 +0000
Received: from PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c]) by PH7PR12MB5685.namprd12.prod.outlook.com
 ([fe80::ce69:cfae:774d:a65c%5]) with mapi id 15.21.0731.010; Fri, 18 Dec 2026
 12:49:07 +0000
Message-ID: <53859333-8c36-4656-bd12-26611363bde9@amd.com>
Date: Fri, 18 Dec 2026 13:49:04 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/amdgpu: Reject userptr BOs in
 amdgpu_cs_find_mapping()
To: Zakaria Belkadi <zakaria.belkadi@inria.fr>,
 Alex Deucher <alexdeucher@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
References: <20261216212923.29653-1-zakaria.belkadi@inria.fr>
 <b3a9fdbf-4693-447f-b50a-6c67f72dde45@amd.com>
 <CADnq5_OwECh+HnkPYU_KETr9tBRyUgh2GApi9Y4oFmT6RdAXGA@mail.gmail.com>
 <2125637660.338463.1797534366487.JavaMail.zimbra@inria.fr>
Content-Language: en-US
From: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
In-Reply-To: <2125637660.338463.1797534366487.JavaMail.zimbra@inria.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR4P281CA0219.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:e4::9) To PH7PR12MB5685.namprd12.prod.outlook.com
 (2603:10b6:510:13c::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH7PR12MB5685:EE_|LV3PR12MB9332:EE_
X-MS-Office365-Filtering-Correlation-Id: 4456864f-f946-43c7-4b06-08df5d054dcf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|10067099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: VKbCbdLqqLYhMVPm2xI9NS+ENQnrJKWCOHDfYyvacNS73vTlubpLuhhElXyHxT2R3P4TYAiOeJVI0AQBrYiIKbPSCekUPO3nEq4DAhmdtL80vG5VNOua2Ig41lMK+mpQhbripW6fPmN3SHksibQRS8pJUYIefKGLcBFAi0x/C11AUWUhK1yOryuW3wCKZJtlhnzbPhZ8zVXIMHNArgHmA0nzkmzNmEUCaf7R4y+nh380h93LTxfZa2UXUQ6+kZ+N2EQ1DyCxZX26fwrXGtsign131ucDoV78PyCQ/RNRtu6N+iL1BL+ZCJoDgFCtO0VHjn12QsVIOU1ZUFzLy7wVTW9cUHexhCnRXi8qOxcFP2zKwVCQneCXPBvc0uRZjcORfzxQfkcAY6N/3jgl7Nmx9BW6gN78BAHTB18+zSRZ2FuwHChvpVQJa86PrPO4Z0y4cliqU+rMsVSbiTYuGDc/uGMZKshTar5w4vuSr2TwMRvP9txusLdd7jPuRaVsdzX22YqcwNWC4Wo0bLuGyHZJp+JOOX7impNTPYX19FjjCmW9Lk9+Ve8JSO2SIQ2ftIlQ2soDBnrQQI5cwWeK/G7Wazy5zir0TqqlGtMuB82cxapy4NJjSQ/Pj2SLb6He5mKrRVOKMawyAgTfbrpyiqHSqnNjHOOf/DF00zKlndPhUaw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB5685.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(10067099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z0VzcEkwV1A5K0pOM3VhUEUxWUV2VUFTb2NmRWVQYjRScjE3OHpLTWt1MjlD?=
 =?utf-8?B?eHZKZjJLVzh2ajYxL0dWOXlzRGhLRW1hOHI5b1dvdHNoM21WS3ZJKzkzY3hm?=
 =?utf-8?B?cS9KRGdNRzUweTdreVpta05adDRNV2NvcTh1cEtHaUVkajByWkNLcUdXR1Jw?=
 =?utf-8?B?YTI1b3BzR214Yk8yQU80M3hnZU5HRHc2U1VqUXBtUUZMTzArZkdJZHQ3ZWt2?=
 =?utf-8?B?ek1ZUEFPVGpHU0VVUXJRUnVwdGxVM1BDSkFsS2JBMlFvM1FVWEZkV3VrSXJ5?=
 =?utf-8?B?OWJYUzZBN0F1UVlDNjNxS2hvTWpzY1k5TXFSY3NFRW1pWEZpeFhlOGlPcGJj?=
 =?utf-8?B?b2JyQVBEeHdoNlVGaVJaL2FLZDdsbEVBVkN6Rng4a1RKUnNrVzdENTFPN1Fk?=
 =?utf-8?B?ZS9lZXBEb0FJSHJvU3VhVXhUcElTbVZyd3NGSjF4YldVYi8zdFlhaVcwc0pY?=
 =?utf-8?B?K0NHRnB6NFF5WVhOZWs0M016YXcrTXFXbzEvd1dSb2daN25RNklnd0poNGxC?=
 =?utf-8?B?b0lVVS9iVUM3SVFDVDNmVEt2ODhsNUxYUUpwMTNzTDVRSG95STdEVXpXY0N3?=
 =?utf-8?B?SzRWR2JvOWJoOTAyVDBJcG85UjhYL0JWN0RsbSsvZU5GQkczY0hub3Y3N2VW?=
 =?utf-8?B?NW5uQnBnOUtWbEk5enhPMko1MkZUeEdyZVdlTFF5dzN6NXNWTk1NUkdqYVFB?=
 =?utf-8?B?VHRBRUNGKzVvSmZjbUxON0xzSHhIb3NQWXVsQjNuL3J6RTVQcVFwQ2ZwNnRF?=
 =?utf-8?B?NEcvSnBJMmZScDYySDFGakF2VUN3bWJCWGc2K1lGL3RNWXJOVHlCdXVkTU04?=
 =?utf-8?B?Z2h6UnRiWFFnRGZNVWppUDdNekM5a0JSYmtFTEVuL2RTUDhKeGFRekJEZnZX?=
 =?utf-8?B?R2FlTWxjNVcwd2FqUUNoOU1sY0dveTRITGFuMnFNVE9BV3N2cjZlRExEeVly?=
 =?utf-8?B?NzhWamlUNWZxV25yNVdPY2NkS2Q5b3gzZW12aGxnRjAyQSt6cWFpTm42UW9s?=
 =?utf-8?B?Q1hMT2hCOVVnV1N2QUltb2t2WDRkc1gyRDdoT0lFbkFiNWg3WjN0N0F6WGdu?=
 =?utf-8?B?TG5kSE5EL25rbzUxckJ5bmxLL3JCbm4rRk9la3Z0cnJObHI5RTZyS3lYaitv?=
 =?utf-8?B?WlZVc2t2QXNrVlZTSlphVEZXUXp4ZW50TnBBT3JQK3doYjlsa21yWEVHYnVw?=
 =?utf-8?B?bHpIUGpyOGlIeVYzcWZ5K1YrYVZFZG0zTlZPZ3ppODg1VTQ4R3ZqbXJ3UmR3?=
 =?utf-8?B?QXNKaTZZbEE5Szdac2pjWXZCZG1vUG4xTTUyaDRJR1JsbmJ1cjdKNWZtVThD?=
 =?utf-8?B?Mk9HbTdGVFBMMERkN2JyTEVuMTZ0Q0VnYmtKVEM4QXV0RWZUd2huTlZlTklh?=
 =?utf-8?B?ai9aYTVNa0RNS2RSclNFUDhxSDJ6ZUYwM3dIRTlrdjRodndraVYyQ1I0UFRT?=
 =?utf-8?B?ZEM2TjNsUmxIdk5aU1ByMm5kMDF3Ym1mVkVBNkpqRFlPQXNEcFpxZmUrdjVq?=
 =?utf-8?B?ai96TmE2cHhtdUxTNGkrb1BacGVaWXJFSGdiUHVpNVQ4dGZpYnV0ZGZ5alRR?=
 =?utf-8?B?N1JsaUhCa0R5a0VRZGtuQW1XcjZGZm9pNGgyZzBQSkJ0bnAra2xsRDBGc0lZ?=
 =?utf-8?B?OGFRZTJJSGpZTTlQN2NXM05yVEN0QTR3cUI1WXBKa0g0WWNwUzBiLytVQzc2?=
 =?utf-8?B?cm90NG1XMm1qbGZUajcyZ1NYdHhPenlTUWV0bkFTMmJmMFNnTnU5SDRpMWVq?=
 =?utf-8?B?WXRjUVhrK3cxcGFVNU9YOGE0YVBGVUJJenJIdGV0MzVWcEtuQjV1RGFXcmtI?=
 =?utf-8?B?b3lhNU9FT25YQTc0STNEZ1VlMzVUQnBaUUh5Q0tLZUttSkpMQ2p1dnBEK0FL?=
 =?utf-8?B?NzAvbE9MbmEyVmJ1WGtFSzNOOTNKYVhEWjVOYkhvc0IyR1h5TFFnd29adDVa?=
 =?utf-8?B?citrUWpFaExqN05Dc2llQVgvRlBYQkFxWFBjTDViNnZObWlsSWRXQlZsTW0w?=
 =?utf-8?B?S2pHWDI3R2xRRDh1Nk41Ylh5R3NkL0VweU41c1lNR2tzdFo4a3hZOEtRUDF0?=
 =?utf-8?B?U3kyOTl2Y3dOQzhWaDdQZDB0SmRVaTNDNG5HYTl4R3M4blZsMVhhNXFHRVhE?=
 =?utf-8?B?Z1NodzlOWTBXSWNpK3VYU04rUVU2OHhRRk9Vb096SjdiemZXNnVCbmF3SzlF?=
 =?utf-8?B?UzQvTGdnTGx1alJGZG5ncG5melloZnhqdE0vakI2N2x4V1AyMG8rMmNoZHp3?=
 =?utf-8?B?a0VncFFFL1RyOU93UjNEUkgyUVJKb0pzcXFxUjY3WktZNS9pUWMybTJNbTRP?=
 =?utf-8?Q?eOKLcTw7p6/UwhtGFR?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4456864f-f946-43c7-4b06-08df5d054dcf
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5685.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:49:07.5603 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8knhByt3fzvccOmNQCU0ZY7kNVSPg2V7/hZeux8SHB8MbAkJY770DOdCPxc8hJUI
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9332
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 20:06, Zakaria Belkadi wrote:
> Hi Christian and Alex,
> 
> Sashiko noted that in my patch the userptr check reads
> (*bo)->tbo.ttm before the dma_resv_locking_ctx() check, so the BO
> may not be reserved yet. Should I move it after that check? Or is it fine as is?

That would indeed be cleaner, but I think that it is harmless enough to be merged as separate cleanup.

Regards,
Christian.

> 
> Regards,
> Zakaria

