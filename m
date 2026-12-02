Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E306606A692
	for <amd-gfx@archiver.kernel.org>; Wed,  2 Dec 2026 18:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=ExKj+ZN9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8627110E632;
	Wed,  2 Dec 2026 18:30:24 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7315D10E33D;
 Wed,  2 Dec 2026 18:30:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
 MIME-Version:Date:Message-ID:From:Reply-To;
 bh=0G/pRCJuM1bZP2UFrEoipnTO41yJOCFBE3nOqpsbjgY=; t=1796236218; x=2111596218; 
 b=ExKj+ZN9PnkF0oMZq5uVYnc846paxNqxdZngEJ9XMu8ml66lGyIj3MiinVs2Hp7iDhUIQiHMUfw
 JdcrEQ0HxSj/ZZoxt1t87aBbHzdNh+pbbYmj0LPcVpAceDdxsxNrAwOK9eIoq+FFsZrritnBYLLb+
 DhwFINBKJUX9DbVgG+CCzs2rsnUqZHoxSYCjhRP5zkl2FD3Akd8/pvmmXE/eDjMl3tWYI0sRbe8PA
 fhKbxLfTULJ9W7Qpg7kzEzazqaZoZaUVk5wd1t2M9XQYiE5ie/Sg6/YswaMBFVkc2oI6zrlSdn7aW
 lj0Oa2sruhPuKREalng88nPHZ2SBuGiK8Hyg==;
Received: from c-73-157-168-91.hsd1.or.comcast.net ([73.157.168.91]
 helo=[192.168.1.133]) by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
 (envelope-from <John.Harrison@Igalia.com>)
 id 1xYp5r-00000001IEh-3IF4; Wed, 02 Dec 2026 19:30:15 +0100
Message-ID: <bdb8b103-55ff-43df-adc7-4f035ea7e8c5@Igalia.com>
Date: Wed, 2 Dec 2026 10:30:10 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/7] drm: writeback: Refactor drm_writeback_connector
 structure
To: sashiko-reviews@lists.linux.dev, Suraj Kandpal <suraj.kandpal@intel.com>, 
 dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: wsa+renesas@sang-engineering.com
References: <20261126042835.436307-1-suraj.kandpal@intel.com>
 <20261126042835.436307-2-suraj.kandpal@intel.com>
 <sashiko-outbox-234745@kernel.org>
Content-Language: en-GB
From: John Harrison <John.Harrison@Igalia.com>
In-Reply-To: <sashiko-outbox-234745@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/25/26 20:47, sashiko-bot@kernel.org wrote:
> [ ... ]
>
>> @@ -2691,19 +2746,24 @@ struct drm_connector {
>>   	/**
>>   	 * @wb_initialized:
>>   	 *
>> -	 * Set when the connector is embedded in a &struct
>> -	 * drm_writeback_connector that has been initialized through
>> +	 * Set when @writeback has been initialized through
>>   	 * __drm_writeback_connector_init(). A plain &struct drm_connector may
>>   	 * be created with DRM_MODE_CONNECTOR_WRITEBACK without being a
>>   	 * writeback connector, so drm_connector_cleanup() keys the writeback
>>   	 * teardown off this flag rather than the connector type.
>>   	 */
>>   	bool wb_initialized;
>>   
>> -	/**
>> -	 * @hdmi: HDMI-related variable and properties.
>> -	 */
>> -	struct drm_connector_hdmi hdmi;
>> +	union {
>> +		/**
>> +		 * @hdmi: HDMI-related variable and properties.
>> +		 */
>> +		struct drm_connector_hdmi hdmi;
>> +		/**
>> +		 * @writeback: Writeback related valriables.
>> +		 */
>> +		struct drm_writeback_connector writeback;
>> +	};
> [Severity: High]
> Can placing connector->hdmi and connector->writeback in a union corrupt
> memory during writeback connector teardown in drm_connector_cleanup()?
>
> drm_connector_init_only() unconditionally initializes
> connector->hdmi.infoframes.lock for all connectors, after which
> __drm_writeback_connector_init() initializes connector->writeback in the
> same union storage. When the writeback connector is later cleaned up,
> drm_connector_cleanup() unconditionally touches connector->hdmi fields
> before and after drm_writeback_connector_cleanup():
>
> drivers/gpu/drm/drm_connector.c:drm_connector_cleanup() {
>      ...
> 	if (connector->hdmi.scdc_work_initialized)
> 		cancel_delayed_work_sync(&connector->hdmi.scdc_work);
>
> 	if (connector->wb_initialized)
> 		drm_writeback_connector_cleanup(connector);
>      ...
> 	mutex_destroy(&connector->hdmi_audio.lock);
> 	mutex_destroy(&connector->hdmi.infoframes.lock);
> 	mutex_destroy(&connector->mutex);
>      ...
> }
>
> When spinlock_t is enlarged (for example with CONFIG_DEBUG_SPINLOCK or
> CONFIG_PREEMPT_RT), the fields of struct drm_writeback_connector
> (including job_lock, job_queue, fence_lock, and timeline_name) overlap
> connector->hdmi.scdc_work, connector->hdmi.scdc_work_initialized, and
> connector->hdmi.infoframes.lock. Populating connector->writeback can set
> connector->hdmi.scdc_work_initialized to a non-zero byte and overwrite the
> work and mutex structures, causing drm_connector_cleanup() to pass
> writeback fields to cancel_delayed_work_sync() and mutex_destroy().
>
This seems like a valid concern.

Simple option is obviously to just drop the union. More complicated 
option would be to gate all accesses to each branch of the union with 
test against the connector type.

Does the union really save a significant amount of memory? I get 
sizeof(hdmi) to be 432 and sizeof(writeback) to be 200. So saving 200 
bytes. Is that really worth the extra code complication and associated 
risk of future bugs?

John.

