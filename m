Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243756;
	b=v/F19uWl0vyUXU5LibXBl+79intnj3O93SpOdjPP5o2BvkkSBIVOPHdB9ic4Cru2QHnV
	 k2tv8nkkMQEuBTUkov5FDkUTyoxXHjn4vUt33UlGLm9+dw+ZphwxHNx8ybhSlcmSPMc4O
	 2GAtc8aN5CrCpsdd4OmWrPvJ91TNX3t51kkQJi+N7od4TTWi4ZQ36sl5YvZkUXVHN1KKC
	 XyXTT/Odo3NMwawxWS+UZPRgpa5gI3r2ycqkoAox1mFgZOSMqzk30/qoGSdKKOdsgsd5t
	 BGqHVkMrsCWkAIhkW1BHfH03tLt4AfZH1iT7auW3Op9xSVlamF0+GkINQrFMbfA/C1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243756;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=7QYQjlhzxyBtJgD0qeQJidhSElsAq305RVIyVcUdmgo=;
	b=llUzz/OZMV2erQCYOVOQDDIydflQNJwlC1YwQW92sC+IQfNXV3N4n01Fnkt9j+A3rmP6
	 5Ka8wHEcq9AGknN2+x1jgBK33OJ/AxqPl5ju4UsXWg4IaFx3I4I0v91uCvnqDHKoKEtiY
	 +2kek3X1Xkx1BSsieWZAGxP6KvgyUK8wreYL1JIegSfyhVTMTlyg81GCyWuk10nK9Ofhr
	 Q+G0VQvfdSUGqt7poUsKFXarKqeFdEG//I7UBeuMy9NIfeYVDLUzka3siu8SuTQBgPj4o
	 auX0aakggdojeNI1jzWQ3oF5afSQ7Q0sdPPlSLY4XlT1FYSTH7Og+YDN57NH7SmxI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DzlCOxhO;
	arc=none smtp.remote-ip=91.218.175.91
Received: from mta0.migadu.com (out-91.mta0.migadu.com [91.218.175.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD05A606A327
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 10:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD05A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DzlCOxhO
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=ew5h5FvSojB9GHtxlTQ1LFRjxSY58s2g1t4A+iyvqI4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797243753; v=1; x=1797848553;
 b=DzlCOxhOUIv2MvzchqTjKObpe+nD4Tid3F3/HKbZiinfVIGYyN6crYrFSCFsmgujDXM1HZc7
 wP+s/tZODIYxbQ9bFK0UBdhFUOgb9XrYgoPSr/FHrGNZupLm/wBTc3hzCgZc5WaRi5cIyO4rIpN
 rpvNTyTIFKyq8ljRNznFs5zU=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 01a38f842759ca18;
	Mon, 14 Dec 2026 10:22:33 +0000
X-Mizu-Trace-ID: 01a38f842759ca18
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c390766295so6079e87.1
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 02:22:29 -0800 (PST)
X-Gm-Message-State: AB4q+uEpqyUVGMy2Dnjmeq0Qj3nRnFRmApjSuhe8wRmfl3r2V/00nlh2
	3xVjyOdtjDSQ5qvTjPnWhABCBcyBu7wMAtVIMIhh0jU3qV8IiKxtF9OI6NHhqzFhJ6FDPiI4hoU
	/lE/+aSeLAIMfeKmiwgLOutjBmZjwFfvQ5B5iY34f
X-Received: by 2002:a05:6512:3d8f:b0:5c3:8538:f97 with SMTP id
 2adb3069b0e04-5c5132e33b6mr144713e87.17.1797243748729; Mon, 14 Dec 2026
 02:22:28 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261214093625.3652669-1-fuad.tabba@linux.dev>
 <20261214093625.3652669-16-fuad.tabba@linux.dev> <sashiko-outbox-268235@kernel.org>
In-Reply-To: <sashiko-outbox-268235@kernel.org>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 14 Dec 2026 10:21:52 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyM_YMRJ2wzxibV55UktBpdGjbj=7aoCDc01axdaUkJRw@mail.gmail.com>
X-Gm-Features: Aa3M54oAdyV5gAchi8ZZFVKZaB2hFLQvytHxJrt6Wqv6gOHm8RiQwxdKG7yyl5M
Message-ID: <CA+EHjTyM_YMRJ2wzxibV55UktBpdGjbj=7aoCDc01axdaUkJRw@mail.gmail.com>
Subject: Re: [PATCH v4 15/18] KVM: arm64: selftests: Add pkvm_lifecycle
 teardown test
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org, 
	Oliver Upton <oupton@kernel.org>, Marc Zyngier <maz@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 09:54, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] KVM: arm64: selftests: unsigned underflow in run_vm() masks
>   VmLck drop
[...]
> [Severity: Low]
> Can unsigned underflow in run_vm() mask a drop in VmLck during vcpu_run()?
>
> Both locked and pkvm_host_locked_vm() are size_t.  If a kernel bug unpins
> pages during vcpu_run() and VmLck drops, adding the wrapped difference
> shrinks p->locked so free_vm() still matches at teardown.  On the first run
> in create_vm(), wrapping from 0 also passes the non-zero p->locked check.
>
> Similarly, locked - pkvm_host_locked_vm() in free_vm() wraps if VmLck
> increases across kvm_vm_free().  Asserting after >= locked in run_vm() and
> locked >= after in free_vm() would catch both directly.

The wrap is correct. p->locked is still the net of what the VM's runs
added, and free_vm() fails on a mismatch in either direction.

Cheers,
/fuad
