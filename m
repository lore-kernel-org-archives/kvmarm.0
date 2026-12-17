Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526107;
	b=1yhoPpM/5GIC6hURAipiKhBcYZRdZ55dtgZ9Mm4ztCDYiUs2VxbEI74R1k/i2AouBzMF
	 JrmbB3Ibc9DRxIAsobvfS5k4IqV9RFN0l0li72WFQHA+p3UW54iqkt4LlCHE9Ja+CUFsI
	 /NESrjlEBEm4hancbvOxidx0le/L0+RepTkSDnVf4kxVoDadc/HjBz92oCyG0X1T83ZIF
	 OSWTmgGT3+NNuuQjpqakXXnRqKiD7oTmQtAmdrcofFk/W/hWBUZ1aKxV6BbnABe1umeH1
	 xhQ0bRUc+6KNtWPCErJ/xHT0cAuH4aM/WsRBCGHkzcLAuNX/k7yiA8Vi/1qJD2o1u2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+p3BJRg/ZvbL5XCsh7v1r1MZLoz1kwEijrV7IZbKuX4=;
	b=rgPykHRbZX47BGf4Z5Det9BaDHiVpUnX1TRuGVUP3kvkZoGNMCgMw8ZJDUO/VgEGbwXl
	 oLg8pUGLiyZQkiWlxKfKOZ72hmWpREvJqwLO9wDSesXGFJXgCgWJ1KOSDAZhM5ed3/NrT
	 LZ87L+61biyMLuNLx20ltihKREULnXbDNSgQDCgkxFEoV1hV8y6SB6WWeoGsNpqKQbl79
	 y4L7IoQBYmwGtO6xQhB/x0ezVNjCjrW/M58NEvYq2cxI1q5RCGL6Lxzr+A1nTF4PnRfmK
	 Y1jTIlvywuzjUZpPZYm7j6pgk6YUcb44W9xGZkpREdkpE3SNZn81OnQhRWNaa2VV1+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SE3z8lhR;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5560D606A31D
	for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 16:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5560D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SE3z8lhR
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f5319947d3so14242535ad.0
        for <kvmarm@lists.linux.dev>; Thu, 17 Dec 2026 08:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797526107; x=1798130907; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+p3BJRg/ZvbL5XCsh7v1r1MZLoz1kwEijrV7IZbKuX4=;
        b=SE3z8lhRdQYuMq+X6xnzrjdLTyhj2VmiVZQ+hepYrKVsWz+80QMCRcKA+X+DC7JCtQ
         l2kvkU5GVnDQRxkYKG8K7OQ1drM1qJ+btI4P/ftEuNXilpZWSRk/ql+IkV+mOzuONSFz
         T1c0kL/FI23owVgjtejTL+Rf91TcHpVd/10lwaQbFwGenXaI73UVxlUuuZ3ABNzcsV+7
         1Y3rdRr5VgZBbttCGidSzB1vMMY23xMbGtQRv7LkHEGPlEJK4y+PgVAO+ohX1iQh8edN
         VRfPIhzj4zNAJ14dUljEaOmDUnGcIe0hlyjxhAaG2FzhmqMExXLcNWS3bGBERCrdQaqJ
         409Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526107; x=1798130907;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+p3BJRg/ZvbL5XCsh7v1r1MZLoz1kwEijrV7IZbKuX4=;
        b=CxosDZw+D8sjqjhCSzTz0cu+EqQW09djEf9xAE9Vmh959UuWsnH1OqNkUBc6oI5ZdI
         mEicEpjWgru5+2CTBc83ci6nlJLHfcVwtuCVmGC6yuQ0Ck11v9jG7Dtu3JVorJjb1t1g
         O8m61zK3hqjToVbyj5E48njTgrijr5u/qLuMk3fHLrHvmZ1vHQivVwASug3acYTRuX07
         JFLBjqqrqx3ctMs31I42BHFxaSD6Se2Uxz4EnibcDK4z0/FqTFOZj+IbWdbpvaXuL/P1
         TUuPgIX4HKuq0YEuJr/EWzzxvRg+hx9oZvW2W76YS6SVSaN5xvV666Ed+91YGD5pmOdI
         nVeg==
X-Forwarded-Encrypted: i=1; AL+hErHFry7WLDNZHg1cXa46h/wopMXu4McVFi/5Vyxe6W8i0TtczbXRMTJaKbNN1nLtJF1YTse0rIs=@lists.linux.dev
X-Gm-Message-State: AB4q+uHzamsN7ug2W9OikYsYLFnGUKrQPvMqG2ZOeDFYac6nOS/EemKc
	zKIfmQMlP58gTQRySblSflMTAQeM6ClS6qE6qfPGIcVXD3R8rscU2WfzFJ7rJOZIKwboagihTPg
	Yxf+CBA==
X-Received: from plde2.prod.google.com ([2002:a17:902:d382:b0:2f5:3c56:bcd3])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:902:da8e:b0:2f5:5595:ad6
 with SMTP id d9443c01a7336-2f555950ce5mr18538165ad.26.1797526106426; Thu, 17
 Dec 2026 08:48:26 -0800 (PST)
Date: Thu, 17 Dec 2026 08:48:25 -0800
In-Reply-To: <05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <05bb7edd-f998-4d04-ae1e-7be485380172@sirena.org.uk>
Message-ID: <ayQSWe-Jrz0mGG-d@seanjc-mac.roam.internal>
Subject: Re: Test failures in pre_fault_memory_test in -next
From: Sean Christopherson <seanjc@google.com>
To: Mark Brown <broonie@kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>, 
	Joey Gouly <joey.gouly@arm.com>, Steffen Eiden <seiden@linux.ibm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Aishwarya.TCV@arm.com, 
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
Content-Type: text/plain; charset="us-ascii"

On Thu, Dec 17, 2026, Mark Brown wrote:
> Hi,
> 
> For the past day or two there have been failures in the
> pre_fault_memory selftest on several arm64 platforms:
> 
> # selftests: kvm: pre_fault_memory_test
> # Random seed: 0x18a30816
> # Testing guest mode: PA-bits:40,  VA-bits:48,  4K pages
> # Testing memory backing src type: anonymous
> # Testing guest mode: PA-bits:40,  VA-bits:48, 64K pages
> # Testing memory backing src type: anonymous
> # Testing guest mode: PA-bits:36,  VA-bits:48,  4K pages
> # Testing memory backing src type: anonymous
> # Testing guest mode: PA-bits:36,  VA-bits:48, 64K pages
> # Testing memory backing src type: anonymous
> # 
> # ==== Test Assertion Failure ====
> #   pre_fault_memory_test.c:334: !ret
> #   pid=3310 tid=3310 errno=16 - Device or resource busy
> #      1	0x0000000000402687: test_pre_fault_dirty_ring at pre_fault_memory_test.c:334 (discriminator 4)
> #      2	 (inlined by) main at pre_fault_memory_test.c:424 (discriminator 4)
> #      3	0x0000ffc9bbdb251b: ?? ??:0
> #      4	0x0000ffc9bbdb25fb: ?? ??:0
> #      5	0x0000000000402c2f: _start at ??:?
> #   KVM_PRE_FAULT_MEMORY failed, rc: -1 errno: 16 (Device or resource busy
> not ok 51 selftests: kvm: pre_fault_memory_test # exit=254
> 
> That is on i.MX8MP-EVK (4xA53, GICv3), the Arm internal CI is also
> seeing this on N1SDP and TX2.
> 
> Full log:
> 
>    https://lava.sirena.org.uk/scheduler/job/396018#L3652
> 
> I've got a bisect that shows this happening due to a merge with the
> kvm-x86 tree in -next but I'm not sure how accurate that is:

I'm guessing it's spot on.  I suspect the issue is that the new testcase that came
in via kvm-x86 commit 0a4c6ef2d632 ("KVM: selftests: Test KVM_PRE_FAULT_MEMORY
against a full dirty ring") is colliding with comimt e0c6b1757f66 ("KVM: arm64:
Initialise vCPU state before KVM_PRE_FAULT_MEMORY") from the KVM arm64 tree.

I think this will fix things?

diff --git tools/testing/selftests/kvm/pre_fault_memory_test.c tools/testing/selftests/kvm/pre_fault_memory_test.c
index 9588781fc540..1f4a7eedc916 100644
--- tools/testing/selftests/kvm/pre_fault_memory_test.c
+++ tools/testing/selftests/kvm/pre_fault_memory_test.c
@@ -312,6 +312,8 @@ static void test_pre_fault_dirty_ring(void)
        vm = vm_create(1);
        vm_enable_dirty_ring(vm, TEST_RING_SIZE);
        vcpu = vm_vcpu_add(vm, 0, NULL);
+       kvm_arch_vm_finalize_vcpus(vm);
+
        gfns = vcpu_map_dirty_ring(vcpu);

        /* A ring entry is a host page. */
