Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2878E606A32D
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 18:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C7Rl7QXS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0105113963;
	Fri, 18 Dec 2026 18:14:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8428C11395F;
 Fri, 18 Dec 2026 18:14:20 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 720BD6221C;
 Fri, 18 Dec 2026 18:14:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 149091F000DB;
 Fri, 18 Dec 2026 18:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797617659;
 bh=jSHAsHgp4Ok2dBdZYpyiEd8BHO8YDBYLMLDIlQe2wZ8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To;
 b=C7Rl7QXS+0TueNjpzBiIy9yKYvnfDy9wXrmh1ma5iMvwx3vOXt13/nTEqHtJClo1B
 9JuO0wfMMDPBPsaAyQ2b+Z1+g2DT/os6rQGaGZQr5LvXNBYp5D6zNp2P5sftjqVJUc
 tYCEXHOBbFvQI2wOm+7bd4G0jNLKCia+WCjxHPE7RVimh/m+Aw/Wdkn1KuWI5ZR5ea
 FVuzpOCp2XmgIYrfJHO3LECsCN9GpaYWOL6hsOsLmIFgDhctDbjZXa4kDBMk1p9dR+
 XaCZbUnLvzMbussHYKXo/4MEn8hyVFug2oCt5cKPBhxhUm7JT6DhKbgc80NKK15HKE
 CbTiBcEegBKLQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
 by mailfauth.ams.internal (Postfix) with ESMTP id 93380198004A;
 Fri, 18 Dec 2026 13:14:14 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
 by ams-compute-01.internal (MEProxy); Fri, 18 Dec 2026 13:14:14 -0500
X-ME-Sender: <xms:9ncla4kzO57kpxLdwXnsdqg67DOcudKFpVIhpKWMRKWu_Cq_jK40jA>
 <xme:9ncla_bmRpuU_f3cHlU6r6VSD1FlVkF0nczelvjyqVj025V80jl8OAdBPK0qL-cjV
 jk0UXG0B-NeJUDLCzExOEy56HmenQkprgJ439tfvhfEh7cONbp7A_2f>
X-ME-Received: <xmr:9ncla-N3sbOj3EpUSWwOzJJvaHlnRnqT81nZ7VZOqeRzF7hplBf0PYsxVLEZuUaVf7M>
X-ME-Proxy-Cause: dmFkZTEj+OA3Fsu2l8fw0cT0QChBuLEdw5OIJWLg6Elpi+471P3W/o4vx+t2465RFkghxo
 hTJk1yhu1X0ZeyKUdNSLhJaNMquOxfS1yUMwzGq0yQdqbeXKPnaHDEFFftkVMiiWytwlEO
 MO0Kgqc3nbDbeSdmvZyQOMfQ2TZD+oxoYi7UolXtvibL6N8tEL84RtRhaOlYAotjnpAFdP
 rvq0n4k/jS1rB8WVNygkpjH6G1pSf+3IK8YODpTlJHJQh9dDhloVUZJ4KqvPiZ9tCuxe2v
 xLpakVZKeSw7LBZWD8QPcIuxjOCyh3cx+htRDIZYBtRXEKXtGO0YLNsNXfUHVuHctGkjR/
 SiU5DpIIMP+SbiCl/SoduZkdTEToABZNhZtsc+/BriCUCsZiVZjEyMUdfbAGB0ornsFTWu
 +qTMcA7cO83bWHZxZx8NT8i3+8BtFd5Fb1ja5mtGgTE3L3BY83/UVvrYttFruRFYoAVVEx
 37M2t+szJvSweEnaGbyNB0Jnvi0DdUZTz9Lf5InB8yeS/ZfwSfXN4DtDY61nGS8VRwEgDo
 omHYwxJg0I743o2V32juJbbFnF5E4XdgzlYw6kpQJF+Yd7tInzCEpVf1Z3jBc4zViuISQY
 C0aycQg+VF2OLYtxsBgL3wih9l0dp8q5IxkMku9zxSRpHYW5x1zLcPA2H2Cw
X-ME-Proxy: <xmx:9ncla0iFvOC1jl5cL0Ck8OSMV2SUfdlrKOzRzUm28SWUmhZg5BoFjA>
 <xmx:9nclayPIa8X-ylioYzlpWja1u1St-nq4gFwJ_J9OgZPbm1B7gt3RfA>
 <xmx:9ncla8p_RFpQ8XUJbZZQLYO6KXMc_51axUqeFBBOY_cgbFQFpoIKyw>
 <xmx:9nclawLdo8C6XzaZbQ8NAqL1F4pxcBPeASYiPQQ-lHRtnayUqVN1lA>
 <xmx:9ncla3imGQaYMnA9EzOKkXXFPy-jD03E5lMx53EjmL5iOdUlSGam00wI>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 13:14:06 -0500 (EST)
Message-ID: <09663d7b-d5aa-43cb-9207-0c9f0a7109e7@kernel.org>
Date: Fri, 18 Dec 2026 19:14:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 12/14] rust: drm: add DeviceType and
 UnregisteredDevice::set_type()
To: Mario Limonciello <superm1@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Lyude Paul <lyude@redhat.com>, Zack Rusin <zack.rusin@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, David Airlie <airlied@redhat.com>,
 Gerd Hoffmann <kraxel@redhat.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Gurchetan Singh <gurchetansingh@chromium.org>, Chia-I Wu
 <olvaffe@gmail.com>, Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>,
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>,
 Min Ma <mamin506@gmail.com>, Lizhi Hou <lizhi.hou@amd.com>,
 Oded Gabbay <ogabbay@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 Lijo Lazar <lijo.lazar@amd.com>, Ian Forbes <ian.forbes@broadcom.com>,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 amd-gfx@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, nouveau@lists.freedesktop.org,
 virtualization@lists.linux.dev, spice-devel@lists.freedesktop.org,
 rust-for-linux@vger.kernel.org, nova-gpu@lists.linux.dev
References: <20261216-amd-staging-drm-next-v3-0-d86f404866f2@kernel.org>
 <20261216-amd-staging-drm-next-v3-12-d86f404866f2@kernel.org>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <20261216-amd-staging-drm-next-v3-12-d86f404866f2@kernel.org>
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 6:52 AM, Mario Limonciello wrote:
> @@ -259,6 +279,14 @@ pub fn new(
>          // won't be called during its lifetime and that the device is unregistered.
>          Ok(Self(unsafe { ARef::from_raw(raw_drm) }, NotThreadSafe))
>      }
> +
> +    /// Set the device type reported through the `"dev_type"` sysfs attribute.
> +    pub fn set_type(&mut self, dev_type: DeviceType) {
> +        // SAFETY: `self.as_raw()` is a valid pointer to an unregistered `struct drm_device`, and
> +        // `UnregisteredDevice` is `!Send` / `!Sync` with exclusive `&mut self` access, so there
> +        // is no concurrent access to `dev_type`.
> +        unsafe { bindings::drm_dev_set_type(self.as_raw(), dev_type as bindings::drm_dev_type) };
> +    }
>  }

I'd just pass this as Option<DeviceType> to the constructor of UnregisteredDevice.

Thanks,
Danilo
