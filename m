Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796898666;
	b=rHsPXjd+bKbj04Fwu3lMl+0UHOzK2z7kbbcip0TBvfEhb5TfGSoVNvg3btpvQmbkmco7
	 WukA5G1lMRlZLo+06h+3wgK+ce+5ppCXCBPObXOvyiSoj5z+uP+KK0y/2l31KoPJD0bPE
	 RYYiBRw5jNtnG9QJyXFntWkaeHalCCrRPOjO1rxU9uOoZHEux26eMXJ4V+rcnYbN3o6Gh
	 +FT1aXZ07dHWtAL1yLSZgRaKocteES+SfV6YlwEcCUIH2BcNFshKvDFfy7aU2ORAMyEP9
	 28j1717pALf77qVx5VhHd5i0iisORj+8Msz234cuXeanp0qCt5u+LUoovv3y8iIJ5HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796898666;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Ub/EQU2evO5nL+Kxh4XihEREZH4/p2GOPy9CN71jHnk=;
	b=fLkd7NYMAzuGc6seVIxH3CGNdW9VI62QaroACBkEftbBgvzcDeOtWUfVxnRdMy1sVt1a
	 zyoiF9r0DTAGU1DqPbHGWU+ORD+G/A0entZuQGNAuQq75lBqQyUXOqySMP5AB+uJSBAoH
	 dj68Nu07hXJbm0lzXw+hAI/AjGMylAAe65EtOAL+zvlmA4RLojP1EtmNVyFBgiPd0TNB2
	 E7U4xDmwKlX4sN9ixX+36IiKe4wITn7vr3AnL3zyGYQKJZh3nN0u0qoR0mxwSdysmTmje
	 oCuODYDbrmedg+GxPg5PZE42bBllFqtM6IJ2ueREWellsSYvy2uPy+f3sotiO8NKjfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7y7y7sT;
	arc=none smtp.remote-ip=91.218.175.88
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E237C606A329
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 10:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E237C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=S7y7y7sT
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=Ub/EQU2evO5nL+Kxh4XihEREZH4/p2GOPy9CN71jHnk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796898664; v=1; x=1797503464;
 b=S7y7y7sTU1hSYBCcYhTHSNNtg+ThwUyM4bBzwN7B3pao5EMcl9hUfc6w3Wrh3TL3/9vOoZUD
 mTpsb8b7WWMyZECrwZFIrQaWagyuLrvsz94qatBwR2vpF+AJQHKmobJmgrcwjchW8WxmEudrajS
 0dwpZhlkPcIGtzyMo8PDtcxs=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 4972ab6f3eb2452e;
	Thu, 10 Dec 2026 10:31:03 +0000
X-Mizu-Trace-ID: 4972ab6f3eb2452e
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso9232e87.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 02:31:03 -0800 (PST)
X-Gm-Message-State: AB4q+uF7u5W3Fvg8OiBoYBjOidrnS+4be2IAHJQZVkbKE8Hq3vlRPpyw
	uRbVCKDfHRNz8rzB/nXFAaeNGdmbikF+lMsZoX9TmuSOaDn/+dGFj0e66xGXQe/b23PqZL4ZI9H
	MjxEFkc4cJchWZw7tVfV37enjsqxR1rVBzZ2LrmQe
X-Received: by 2002:a05:6512:3e07:b0:5bf:c3e1:532b with SMTP id
 2adb3069b0e04-5c472a599bcmr91505e87.5.1796898662781; Thu, 10 Dec 2026
 02:31:02 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261210083513.2257593-1-fuad.tabba@linux.dev>
 <20261210083513.2257593-15-fuad.tabba@linux.dev> <sashiko-outbox-260603@kernel.org>
In-Reply-To: <sashiko-outbox-260603@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 10:30:26 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyETvFqV3VgAM+EYwq85njfGiG2f0CfuvM4NWuTc30_bQ@mail.gmail.com>
X-Gm-Features: Aa3M54rCI49NSt-1OUL2BOc32BriMY5Hlp0qZUx5F2-bVsR4XC5o0op_aETLGIE
Message-ID: <CA+EHjTyETvFqV3VgAM+EYwq85njfGiG2f0CfuvM4NWuTc30_bQ@mail.gmail.com>
Subject: Re: [PATCH v3 14/18] KVM: arm64: selftests: Add pkvm_isolation
 host-access test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:59, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should test_process_vm_readv() skip the subtest when process_vm_readv() fails
> with ENOSYS?

Yes, the test fails without CONFIG_CROSS_MEMORY_ATTACH.

Cheers,
/fuad
