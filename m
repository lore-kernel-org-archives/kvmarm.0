Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892649;
	b=blicWsixW6S2Zk7YS5MK23ECKHLHbvxlStmftIpiLmDFtY/y/qF55GXuUD+Omei1fP5n
	 nzmQffSKdoE9Z4e3Y4+/lry3scpG3VCOrNYx/7Wfk72Hc4D9vbFO1EOlNRYM2mO2ORuvi
	 /dq/wSTPXWKvygp3hXy9lSJZxTDb1T7DjKjiZ5p2Rayz8jNH0SFcvoWm3mPHyB9e31p4Q
	 uji8AH023Na/jyaJFljfN7WhPXdpxbkQE8kwLAT4oiHgz9gDorGHAfBnLBsfz+c7cOCy7
	 JL39rzZtop5KjxL+5V4hHq81B3zTAHDTOL7/OjegNSz0KmyKcnJ3nuyNwn3YlfoxtPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892649;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=27J+y7IvCIRk3GZHnOwGxqhmNz8VKm6LFapvNlEusX8=;
	b=fRvqe84ppuJl9b+mxYYz0CrujBHlFIwGXRF1hKiFmamHfViKuRYRYyxODnwfuXIeyd7H
	 VT+qtDT0Fpi8eITVe8FoJHBDCglMbaIwgnGHQoG3rbTLys4ek9eckU9FMnTU40AInsmfn
	 MoNjbzBIb3TAxhDhPiDZeF+jayX6knb3tF77pH8gTGlVseranS3mQGNRIjmrfabsE8VU1
	 E1jjud5ltA6FFdeALrdaia+CqldPM+zfFHP9Wg7dC71cCpBubzJHuaIdyUVZPqvgl5C1t
	 fDLk1n7cIF55aPFLdvx09v7RxZPb9LWTE1DNIL1NlKSu6hmPwx0G9um098JNEE8H2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j+9zGrfi;
	arc=none smtp.remote-ip=95.215.58.96
Received: from mta1.migadu.com (out-96.mta1.migadu.com [95.215.58.96])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25151606A31A
	for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 08:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25151606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j+9zGrfi
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=27J+y7IvCIRk3GZHnOwGxqhmNz8VKm6LFapvNlEusX8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796892646; v=1; x=1797497446;
 b=j+9zGrfi5Xjun5mpewnYW2pg1YMu/MLKNvbopY5L9bY/AWbbRR5ykxLY/dAN+sOrw6IAnNU4
 HlXKUbuId/6MPhLPH8cBYpSeHWTGPfvi6EG8vYyUu/bPDjQ/nNHph2Ws62QKJeDco821Ecp3nXS
 FICc06EJYLtRHLNNxKQm/pJ0=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 8a09e11cb0a436ce;
	Thu, 10 Dec 2026 08:50:41 +0000
X-Mizu-Trace-ID: 8a09e11cb0a436ce
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6026e87.0
        for <kvmarm@lists.linux.dev>; Thu, 10 Dec 2026 00:50:41 -0800 (PST)
X-Gm-Message-State: AB4q+uHSbLr67ZdSjB9RC/chQcrNm3GR7QVMf9un+LkYkAgDnbzZk6GN
	BJEEKi36Y0AqdmYvDdTWJR37mPEXdUN/VQiMSxcSFtMtABAWY0ZiNqEF3jvHPuSe9o40nKVpcbQ
	0N7n5Yuf2sLPfmBTXygW7A3lGFqKTeTy0dnp/ALmn
X-Received: by 2002:a05:6512:3a93:b0:5c3:a201:eff6 with SMTP id
 2adb3069b0e04-5c4e22f98ffmr57776e87.18.1796892640691; Thu, 10 Dec 2026
 00:50:40 -0800 (PST)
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
 <20261210083513.2257593-2-fuad.tabba@linux.dev> <sashiko-outbox-260561@kernel.org>
In-Reply-To: <sashiko-outbox-260561@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Thu, 10 Dec 2026 08:50:04 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwg25oERndxVjJwox1SAmaYyVWdMPydObu0XJjvDqW-bQ@mail.gmail.com>
X-Gm-Features: Aa3M54p0-ToKMY9zmJnuorcXj2nY108PBLFwZVLMSGOuYhqX1kJGsYAhYDuqWxI
Message-ID: <CA+EHjTwg25oERndxVjJwox1SAmaYyVWdMPydObu0XJjvDqW-bQ@mail.gmail.com>
Subject: Re: [PATCH v3 01/18] KVM: arm64: selftests: Inject an abort before a
 vCPU's first run
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 08:44, <sashiko-bot@kernel.org> wrote:
[...]
> [Severity: Low]
> Should test_sea_before_run() call vcpu_assert_serror_pending(vcpu, false)
> before kvm_vm_free(vm)?

Yes, the other cases check it. I'll add it if I respin.

Cheers,
/fuad
