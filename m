Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817641;
	b=XozYWHN8uQs5S2XghFKvAFPwPd0VrvkcZ0aU1MI+x+8u/mBm3Yy7p+YIw742nL2oQm8t
	 71hNUHMUpCe3u3rm6uhP+n0HgZJfoWuIAZAYQr6KoYhVqEK6dhfra/aLytUHj5cVppaDN
	 1fH8Qqz8itN/je6CYDVisDaU7guMLUIoJOl40mcR6iefPrSi+nGgMA+h9I3FsZ875ZkR8
	 mLA29RjV+KIjIErIdvi57obpkYv480lFASiqMpD4NSeTOcAb93e6LQF/6b46Hzr8OG0Qk
	 Es3oVqePRimTkvKxMelW95ihgBHED5ETX5jhI/t/vdEm+1SmAm/8Q/oqHMrLWNL6BJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=7fjPHNMcVBM/bCVW/PvI5t+zRZJDOdopD6k1G53hFoQ=;
	b=4v/dUMb3LXB0DnD5eSL/VhARJALejn3cGvSuSAUz2rnxsYceAqvEX32l0TetioS4zDtA
	 MnXdlpqTxSTQyCULx1h+WrCMqS1ggROKzeawkRhvkbtXtgyP4v8WoER9LlnAhgYnV+QxL
	 ErKHRlA2xNThSddbe5YEd/M3pdJtwudajnBNr31z22h14A+8/Bv64VzruK89aHFOQnSaE
	 YiyEFK3tb1qPgDHyFcsHz0VsYjZiPlDqOZUG2zq0LMUtdz0creeYXIDOb7+JkVPMXHcmF
	 9Way4qwzL7yz15qQZYV6an/p/RKUVrlRmZMibQ2hn+0RUqwaeD6wQJsswHOelozJVBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HauItURJ;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CCA606A31D
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 12:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HauItURJ
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb5b33e2ffso29515e9.1
        for <kvmarm@lists.linux.dev>; Wed, 09 Dec 2026 04:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796817639; x=1797422439; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7fjPHNMcVBM/bCVW/PvI5t+zRZJDOdopD6k1G53hFoQ=;
        b=HauItURJqSJwED2wGo9Lrqi8jhbDj+XUIeJwcuHcUPrOzV+14aJ+ddn+hfJk6PMbVq
         3m7eDdiWWSI7Pvlel54EuQnxtJNeZvy59qFeMquArcTRRcGRXB87Hgk05geGOfunS+AV
         bINwVX8TeeJMl3LfR7vE+aB9BGDpyn9fA6nVgZlSvkoVrpUEqD7aK3fATV5K2uYYKucD
         6pSJafFAnbSfkZd6B2dWPKYvdS0lVKUQYxEXp+P0SM1wm9P8hsDrc1D8b5eznrywkwGa
         gn3j1wkqEBJzP5KzI6l9W/sCquNfIXrbXNBvu7/D7XgXHSPU2MvAXsxQcH+BYaDn6xpm
         yiuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796817639; x=1797422439;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7fjPHNMcVBM/bCVW/PvI5t+zRZJDOdopD6k1G53hFoQ=;
        b=vVrgi1TrNHhzfJUz2SmSHy2VkI/9CUyq+/rYrEvmlIPFI9MmLObu9bWOoG5TwqH/4L
         tCNYkbidXLK9crJccA09x0VOoVZnItXUzNcIxyDQwSH5Kb6ioQ5lq15wB/JhBl6HQMJI
         BKj5PUlyNMnC8quBJmJKlerDoMKgqlmMXg3311452o1fsLxsts/66zGM4xwa+aN8QP1v
         yTvYqzDt/nyXsAWpcNu455pkC2p4A8IgGO8pNwn+ZAdJS5XBT4rLlLaOp7PyogN/vNh6
         Y6X1Cdi7ytttpotcVE4ytAmAFq1PBCxyDegR+C4lchUz7r0rMKlhtd7Ln6imOC9e2/RO
         V74Q==
X-Forwarded-Encrypted: i=1; AL+hErH54kcri7UCtHYasVfTExyF5/bF2rY1b+Qol3RmrZyxyVCSylAyJi4tz2QVl8FfhBGlt2cbQUw=@lists.linux.dev
X-Gm-Message-State: APuU4Z+sB21Oi4eOzSZJOPq04Ps/jiV/Shtfyf1ZcS6qSxdbY7A11NUh
	Kgd1mpqgW3xxMvMRI4I9yuss1iqQU7eN72v0VfPy9D5nwltXBozB8ggoaepXo+7hhg==
X-Gm-Gg: AZFdTZdlgh3Poc2vblMDr/QzLPBhcEUkAhWqAkAD0gOtAU03IIsC0iWS9JnpJ1KAhPa
	hjZn3aorvcUoTFiV4LJCdOq8EakM+ZkxefAXrPZRQRI4MBXZkaBWcHch70us1nf5RhGEixCZObi
	znxolVrB48u/J3XbJDAWh2EbHlpAsw77vuA/CkJ/bFwooFPQ7yc8l/Exkk89LMpuhEjmXrAgxKR
	O2GkPTCo7yCNJEyKdocAvz3RE910loisDU5QdMOF3xCwiGqsUwzPhibdsAxVgmalAIVWRIsoxBz
	3q/hTxvZl6sBvxmzaPEbFZ1mNUd1tM91r105IeChn2eTll4qmq6E7aRhxzPiKty8hQpGdQP2Qnj
	WEDnCBIaHnm8QyfiH/BsdAL6jZZZUKr3rtM5NlY3vW75YbLS7iWFp/R508eVB2/e7WvIqKUKpC+
	7b8Vo08pgdBkJYlAlQWY5JrHtD6XhG1rAAw0nJLICy0deSR/f454ZWyGaY9ZmKZmnk01rUhqp0A
	m+47bvnQEDNDgy5EdNPbh4GcjM8MCyqhFyMuVMlqGvA/r6pWGAcqG2l2kH4/x3O+7p0ShMw9FUq
	zbjRoe8qGTxh2OhSGuVIunbfkOcNvflwxEiGMDf1Gs4YIYNyqUpmbP0wlMqdeP19R6lhcdCJ3qX
	9g3PCPgNj1JMKruRGghuQ94GwEhtcxYMqMRZe
X-Received: by 2002:a05:600c:29a:b0:4a1:d2f2:9fbd with SMTP id 5b1f17b1804b1-4bc0f693466mr294065e9.0.1796817638963;
        Wed, 09 Dec 2026 04:00:38 -0800 (PST)
Received: from google.com (250.192.189.35.bc.googleusercontent.com. [35.189.192.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006239sm5593113f8f.33.2026.12.09.04.00.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:00:38 -0800 (PST)
Date: Wed, 9 Dec 2026 12:00:34 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>, Leonardo Bras <leo.bras@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>
Subject: Re: [PATCH v2 19/28] arm64: Add command line switch to disable
 FEAT_S2FWB
Message-ID: <axlC4hUOh5ipboLk@google.com>
References: <20261023205610.1044532-1-oupton@kernel.org>
 <20261023205610.1044532-20-oupton@kernel.org>
 <8633s6wy8e.wl-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8633s6wy8e.wl-maz@kernel.org>

On Wed, Dec 09, 2026 at 10:21:37AM +0000, Marc Zyngier wrote:
> On Fri, 23 Oct 2026 21:56:01 +0100,
> Oliver Upton <oupton@kernel.org> wrote:
> > 
> > Assigning noncoherent devices to KVM guests does not work when guest
> > memory is forced writeback. There's absolutely no reason to support
> > this configuration, especially when disabling FWB is a valid fallback.
> > 
> > Add a command line switch to disable FWB in anticipation of KVM
> > mandating it for noncoherent DMA. Use a kvm_arm alias that can be
> > remapped in the distant future to select passthough S2 attributes
> > when FEAT_S2FWB becomes mandatory in the architecture.
> 
> This seems to be going in the wrong direction.
> 
> If we have non-coherent devices, then the solution is not to expose
> something that says "no FWB", but to have a way to make the S1
> mappings be the source for attributes, just like we do for the pKVM
> host mappings.
> 
> And it should be done on a per-VM basis when such a non-coherent
> device is assigned to the guest, not as a blanket statement that
> affects everything.
> 
> Yes, this will require some extra plumbing, which feels like the polar
> opposite of 0c67288e0c8bc ("KVM: arm64: Allow cacheable stage 2
> mapping using VMA flags"). This will also have interesting ripple
> effects when it comes to safety, and will probably require some
> improvement on the RAS handling side...

I was looking into this recently, I just referred to this patch in
another thread [1].
At the moment, VFIO/IOMMUFD reject non-coherent devices anyway, I
was looking into extending support for those devices and my idea
for KVM/arm64 was a per-VM FWB disable (likely called from
KVM/VFIO bridge or earlier).

Would that be completely unacceptable?

[1] https://lore.kernel.org/all/axhZfqgvg8D2Enkn@google.com/

Thanks,
Mostafa

> 
> Thanks,
> 
> 	M.
> 
> -- 
> Without deviation from the norm, progress is not possible.
> 
