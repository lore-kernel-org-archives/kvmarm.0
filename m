Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681574;
	b=An6W/0fLETx5uP1Ya1BJ8nmPCWcMA+71SNH6FgZArJHPKqsKMtUS/9H4OS7AQj21vKti
	 hA/SDr+1YZaMR6bc5MzL7QhJ/ohRXFL6YD5eRLGzeoVu76qh683enAb3/KCaCz+2E2iAq
	 K5496Lxxg4eFfqP0icZaOWLdFVVatq/nTHmCWMJrXdaKg9LrE9kVMblTH276GKpfh4BPo
	 K9OZ7T9KmHOOnHVOd4hN+IBQ97Q6ckR9EUCUWsYyUp6WXQMdbKgtXbPppptN8qVrXUhhz
	 1EdGFzIUD51vldklVhF9p2ATavmSUzsKw1TXvVqqU6HPnhjdmKBHTH1vlUiI3ILTsNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
	b=lccQ45u2GecyzoHHS0ihAi73D5boTvbjfBZqktzscsmS82X97y8sN2Pcp8MSPOY+/Euh
	 p6bc0dKS3ai6lHWdlSLOvuctdr+DPHhkD4rFYMM/YHH3eupPhWvqLNpwjCgTK8r9AQDpX
	 3MuGYn7uHcNQ8JHywGEY5LFwZZTBIhS6EUrnfE9+vgPjpabEZRc/htmO7cmm3f2/M+mvK
	 JNerhPDKOvUUrTu4nDE+gtJ7DT9syXEiBu9sjI8aXq+ROUFXxoRjHY8uxGkUYvaqC6SJO
	 JxKiGcTtknKfsJGI6ucFcFDk6B/fGaGVBzvZEqn/Q5nTX37GcpazL+NKp6ZqgufHUsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lu4quroH;
	arc=none smtp.remote-ip=209.85.214.197
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B62606A33B
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 22:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B62606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Lu4quroH
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f040056fd0so1631065ad.1
        for <kvmarm@lists.linux.dev>; Mon, 07 Dec 2026 14:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796681573; x=1797286373; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=Lu4quroHIqN2hOHOF8gikadrH3KjiHKu2f8YBA0PghZ4pRxsMmKoc7DxVyxwh9RFOo
         ieBTsoXKYXkrLG9Odmf0JO6uQ9RQ3gGHcvgXFc79BkmO4529ou3LjVLoZqRMbwDxw4Ge
         NAnqr/9WcPy8kFCPsc9yBVUN5rV+qBwFh98RnXj6jJgsuKX87ZT9IuHnprxNgnfo966T
         Ez0WsXhSGUgwnwjQzX7P+Y5oeBKKHC4QXPLnzKMQTKyP3ae762LM752MmID8znPO72zQ
         /dTVOSBeeHrOoAs9uPvnwjk7VLaaHBfMaar1/ZH2be3vXRkunQtOdgd1QVbdeUEQ/56N
         gv9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681573; x=1797286373;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVx9vxDlm1ckzX0g0jbZio4x3VbgP0rZelTz+C9l3HY=;
        b=XtvwMaqOrwFoHMLipTbVF8cIvDqC9YQZ070rTyUaaes0/y7T7Y9iYkQvnuK34CgXNe
         3+oiFD7b73piXpceuQzddTQCutTzhFc3KtgXsCW+Mna3gtQ9xnitpYx7RQNgR40EM/L0
         wNGRspeq2QDmkI94uFr1LcA0Nq1yPkh0/4tmCO39Y0BBP44kJYB4eNyFpxM4BFDSgvP7
         douD/ef9uDyNEpuBCUM4D9B3KHuPI/DRVV+dsNvlyydPhvMl6Z9LEc+bfHUO5vZu4MHZ
         FNnBZPd58Rz33a7+AS4av3a8LdTlgVQKVwOkHCnOGD/8/caf+iB8L0u8AvXGedw79vAu
         gw0w==
X-Forwarded-Encrypted: i=1; AL+hErHl5NjQB2Vd9PtdVuTtJnMG2gNtE0LyPzDySZ+a/2O+4RqT2IffUi+vDfsbbZszxv/Zhv3a6h0=@lists.linux.dev
X-Gm-Message-State: AB4q+uEOWA+hLB2ZmZHI3oNl/m52L8/bDFQ9hEDrxeWSHLb55SWqz9I5
	84H3Bl7FlXpLnbvvMbiK1QbD79sIFy875MkZrYj8FScjljw3rDfhb84RhGxmMAJR/qcGcAzgSoN
	9AHFuPQ==
X-Received: from plbll6.prod.google.com ([2002:a17:903:906:b0:2f3:bd0a:f7e3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3901:b0:3b0:9409:6969
 with SMTP id 98e67ed59e1d1-3b84bd4c8a6mr468375a91.19.1796681572529; Mon, 07
 Dec 2026 14:12:52 -0800 (PST)
Date: Mon,  7 Dec 2026 14:11:01 -0800
In-Reply-To: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261123113435.1170711-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <179668116742.58383.3478586518842826851.b4-ty@b4>
Subject: Re: [PATCH v3 0/3] KVM: Bound KVM_PRE_FAULT_MEMORY by the vCPU's
 dirty ring
From: Sean Christopherson <seanjc@google.com>
To: Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Fuad Tabba <fuad.tabba@linux.dev>
Cc: kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Isaku Yamahata <isaku.yamahata@intel.com>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Alexandru Elisei <alexandru.elisei@arm.com>, Marc Zyngier <maz@kernel.org>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	Wei-Lin Chang <weilin.chang@arm.com>, Anup Patel <anup@brainfault.org>, 
	Atish Patra <atish.patra@linux.dev>, kvm-riscv@lists.infradead.org, 
	Will Deacon <will@kernel.org>
Content-Type: text/plain; charset="utf-8"

On Mon, 23 Nov 2026 11:34:32 +0000, Fuad Tabba wrote:
> Changes since v2 [1]:
>   - Added patch 2, which warns in api.rst against calling ioctls other
>     than KVM_RUN while an exit is pending. (Sean)
>   - Mentioned riscv as well as arm64 in patch 1's exit_reason
>     paragraph. (Lorenzo)
>   - Collected Lorenzo's Acked-by on patch 3. (thanks!)
> 
> [...]

Applied to kvm-x86 generic, thanks!

[1/3] KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
      https://github.com/kvm-x86/linux/commit/7c3f1b0b771c
[2/3] KVM: Warn userspace against ioctls while an exit is pending
      https://github.com/kvm-x86/linux/commit/fc065602da61
[3/3] KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
      https://github.com/kvm-x86/linux/commit/0a4c6ef2d632

--
https://github.com/kvm-x86/linux/tree/next
