Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327942;
	b=4p9+TwSWvbv3wmasvnBYV1eefwmUwmkaaFY/iMW2aPPkmxIzHOZDKCzZ8ydbzQDDaj1w
	 qxptXKL5ej+KxCeVV5zsPL52QXS97fyC9P+Ra0+8Qg+1musk4lvum3vOSyMb73EnTvRGA
	 JZ1K6d/ze64y2S53+MQKgPKBXS4cUDAWGC/j1u9jcZNxtkhXp58pR9aKfzT5x53SDJVQU
	 diz7g/0i206Sng4M4fjUIBv6Z7IyeXz/kphJEhANfZEEFd4Toe8ziHrJeqx7I3rnat0u1
	 uv2ZCP9JhLg/DrCAK0sV53/uz+TgUef007kPlZzIVUS5nS+yv5MFcMMSaSqEeeX510g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327942;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3uU2RnzCq3aRCCv7RdthJ+TohmVatRO+lcRyvI0bN/k=;
	b=OCfEf3Y0rjAMENVc31XQtzDRvylAobF00V37FUReDPfOX2WGj+4HqWdym1iQbcL3yLtH
	 AzI8blCHHb6X6gukPIsmxrgfo7DW+AWFmtFQM7Wdt3D/E75tyUbPhQZv1Sd1CDu1/B0fw
	 6KuWuFgEZXVEGABjPPsprskmZAREIQm/EFgakiss+cxwwAKMvltwrFPOhop/FrSjG0WCA
	 iGjS4n7kYXdu70z4qTtGK041gDPcA1PP0jZrK6OXmX969wBsjqpdFbfgmAdW+b1H9qhZx
	 aajKGFLkh8GnA9gibb67putdTt+Jc9GbvRqsCrJJpBnUIWhNCtZW5AJ9UrgbmTjFpHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qxnZqBrB;
	arc=none smtp.remote-ip=95.215.58.203
Received: from mta1.migadu.com (out-203.mta1.migadu.com [95.215.58.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF8D606A32E
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 09:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF8D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qxnZqBrB
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=9/PtkwedwmDs6Zr+y9KMUhDlbPoT1NnVboHdG2Xqkb4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797327940; v=1; x=1797932740;
 b=qxnZqBrBHSRzrAwBLTmddgXioeqMrtZowj7MaeW0RGYhNRmyceZ740jKIR5OgHwghUiantHI
 bKBOhpZdJfZdjSa2AqlszBq/AwSw9smgOcg9geQnhlwS8rWT5UA5+faeMnsOIJbhgM8Y78EDHIj
 KyoQRl42QJtA4f2nWsQ27hHs=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 78c3deddaace72c6;
	Tue, 15 Dec 2026 09:45:39 +0000
X-Mizu-Trace-ID: 78c3deddaace72c6
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c35549daeaso7190e87.0
        for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 01:45:35 -0800 (PST)
X-Gm-Message-State: AB4q+uH/XCMl2ryDaZ1wFsiTflnFZ54aDtHnpdrDB1H5krCdCs3SdDJH
	yD4vFUZvwdhxQ72wSvUJE25DOgPsait95RX2muTFuPUw0fzxQ7NQtKZQv8qBqosAUFp+vBbPwfL
	Srqfi//hYAP+M/moubrGzbqb0IBwTOyg1p8k0yL5w
X-Received: by 2002:a05:6512:3b24:b0:5c3:9bc3:cd29 with SMTP id
 2adb3069b0e04-5c53d90f1eamr89209e87.6.1797327934478; Tue, 15 Dec 2026
 01:45:34 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261215091156.2373660-1-fuad.tabba@linux.dev> <sashiko-outbox-270294@kernel.org>
In-Reply-To: <sashiko-outbox-270294@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Tue, 15 Dec 2026 09:44:58 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
X-Gm-Features: Aa3M54qjt4beVnwr_Zw12NGG1YqZL2IckqXi60hNAlraUY1tlku6i9KOC_-7zUo
Message-ID: <CA+EHjTxXu1ft5J-Nb8-LeTTk95aooJ6EadYqt=6HHkwVc=_U9A@mail.gmail.com>
Subject: Re: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a pin
 returns -ENOMEM
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, Oliver Upton <oupton@kernel.org>, 
	Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 09:20:58 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] KVM: arm64: infinite retry livelock on -ENOMEM in
>   protected_pkvm_mem_abort()

Intended, as discussed in v1 [1]. The vCPU thread can still be killed.

Cheers,
/fuad

[1] https://lore.kernel.org/all/axx4FRMNEwMseO3Q@willie-the-truck/
