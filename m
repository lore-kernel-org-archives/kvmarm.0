Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374103;
	b=zd86iyELBFgbwlYpR7Nx71FiuIriEKyfA3blKrz06qZHmUNBc16v8E6w/y90JHQyXWK3
	 IS4iKGH7nvTpSc0ZlAwe8BHk3VInQMGXv/pL5orxd0EL+GMipaLoaJMZo9e0C0f+uckbi
	 G8pNnYsY+hbIr5HiV+g/GPR8mjFAL+LnKqaQfH2x50Uz7QNYrhCF4Pxn2sks4u7wtWbhX
	 VcyrgRX6+31UOCaY5UDVNne22QXnJGqp/WlCLgM4HuSAZUiW7Hwz1+AMF8Uuw9hWJar7v
	 hK15mWo1Pb09pq+FWAROmB1f626xujanHFVIT9GHFMQFXP7UfF7Uo/MaZT2xwDjZ6jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
	b=a54BQr5AHF2bt8wiMeDluDzH4XC3fVf0T0CvnxV/5RNzjHoCn5MjS1hu3kOpOXfdAEqb
	 wo6a0fOwGC5X46O6znosTzvvL+Nvkm6t9Ryj+HFX9451shPPtVObVhhgy58PehnNSOdGB
	 kFGInG6vXZbBQ/kYA2fBSbytEzHAGzZX5dqk5PlmFcrUOWNGg3D5bduOG1ft7Fgjk/cX1
	 +Id7p7pCpMtfa/gT1Ye6aVjwSpIsPblafkQqCRLIcoDpo9G4CyFlWm4cILHV4nn4qFkch
	 b8vQAzh/N/uHilv/LSmo7+ASoldqyopd/M2Eq1/+mpXRwL52+StUpFO1REa5MDLk7Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=DMG7h+Gg;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3603606A691
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3603606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=DMG7h+Gg
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48e3b22e971so323496f8f.0
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374101; x=1796978901; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=DMG7h+GgEaaUEtJaKIqpGAvflfial8mIjPY2QBxpcXQdnUqmyTuMwwSa0ty8bApo6H
         eD3ZVVBjHug20ABGzT/Eg1xXALOTjTtqhLwCCkjmb14rPrShjRQE2pw8YRXuEqlH14ao
         mxfl6zw8Tb/sRTSnCYIvUHgd8jFTkdNFxmurnfwJZK10Nal3sVa6TUf4UyO2XZChAODO
         fYUyfyeqjZzKHoeQ5bZFD2FjymX/Gg3AXSO0gJASBIUREcLOwi8g+rhOd4M52uroczuM
         qMPfd75G871ek6dWATXh+fuzTiNxWaqSS9cKosM2DcJnW3BkU7YXh8/513hUo66NOw/v
         RshQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374101; x=1796978901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fa68+9z0FXsZwd7X17lgZ6l6h7ds/0CDZkPrXWHcsAc=;
        b=pnWLP6yUUmFz5BiXTeJNW0L9Fs+BKifYh+MXOK172hGQOlj/UzbtKBVCYOMpzaLkFL
         CpOn0y/DDhRUIhnpso6sbdwRJOboHn08Fjt+GoCfdl10JcgXBvn0PwIKfMzYqa8BjlJM
         tUYTKV9Fb6ePOD/wQBQ/4xjY+0sXMZEld7ch7J3NmvyCgJJKfq2A/NclidwgRns2J3rX
         ibXg5Sw45/waOhwN2tlXv3hxpPoSX9+uCE7FHNGaVPcZfXVJv16BtW3dxkyzR/zz7Di1
         D7aJu7o2PL6kTE5RCaZkx5FCXX3W4XCnUBq9nYATOKJU2rSUVh2wr6Hu/Wg42po+Il8m
         pMRw==
X-Forwarded-Encrypted: i=1; AL+hErGSDtvEfkNwhtUA8kGQM9Qicqtlpgz2mtA0bjqRycldbHCGoB5toYFS4bsZ7dy0S+Sd/uX8MVA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9vn2fCJsaltvOCfqgLfhxDkX1STuXDIAy1VDRth4aZyJwSeDN5
	HQIvGToEW+9kthZ1fuOOwzVgDrnbBEix0a453WXbvUj8uadqo0bwQ9i1OLoA1sfC1a8=
X-Gm-Gg: AZFdTZcv92JnF68gRAUZlzhU3MCH5xknC/ERlKDbslekUfAdkAQbMycXw1lDaMPb69Y
	1H+rUhD1fCz+j8vprIeNKSDhcTh9YbWe8PnH/Vli3Hso5W725fLA9LF0VmgYcJXqTeDIMKDx0V/
	pWugA7kabMEMZGNTKU42tQex9ZTfLoKUIO4A0kIL+OHz4aZXE/Y7iJicqVCpcsupMEwlCE5ZAEq
	j1M5RoZ5KBtHmNY5wuCjG0PHdq7cFHmCkTKpPsnC2g/UjbEPvQLQ6ErSWnhR3kISwcJQRrHUbez
	mo4jjrQUCpAL8txEvPxp+bBC5DW7Ezf0FAEtVQyh8f7UykqH9s3+QsQwUHWJ14OqEltzDZf1rzj
	G6s506ZnD8FJHJfti2ZUvxvtZOFGcp4DiO2Ua2V/DM0U3YjHMGgV8UmL9kIEqH36A+3s+CBHror
	njn410XbXs9WZ4TDarP2uHLr8y3DLp7+zbzrLFMcqGMyeUUFT2l6QdR5IUToo43RQBDOFXPG3Rd
	NyUJ0wAEwZ56gEjphZkyhsjOYslScQAFDo09XGFBLyARROHqhDsLkQgLPhgeNyArKg9RGs5etq9
	zY5wuHs7+LFBA7s/B2k=
X-Received: by 2002:a5d:64c5:0:b0:4d0:ceb6:cbc1 with SMTP id ffacd0b85a97d-4d1e8dbce3amr2827944f8f.14.1796374100816;
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm3923941f8f.32.2026.12.04.00.48.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:20 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:06 +0300
Subject: [PATCH v4 2/9] KVM: arm64: Drop an incomplete MMIO access when
 resetting a vcpu
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-double_exception_v4-v4-2-523921511673@pereq.eu>
References: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
In-Reply-To: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Marcelo Tosatti <mtosatti@redhat.com>, 
 Rusty Russell <rusty@rustcorp.com.au>, James Morse <james.morse@arm.com>, 
 Eric Auger <eric.auger@redhat.com>, Sebastian Ott <sebott@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

When a vcpu exits to userspace for an MMIO access, the next KVM_RUN
completes it.  So for a read, the next run increments the PC counter
and copies data from userspace to the destination vcpu register.

A reset should cancel the MMIO read/write access.  Otherwise the next
run will copy memory from userspace to the vcpu and increment the PC
which skips the first instruction.

Clear vcpu->mmio_needed in kvm_reset_vcpu().

Fixes: 45e96ea6b369 ("KVM: ARM: Handle I/O aborts")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 10eb7249aa9e..26081d273408 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -199,6 +199,7 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 
 	/* Reset core registers */
 	kvm_reset_vcpu_core(vcpu);
+	vcpu->mmio_needed = false;
 
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);

-- 
2.53.0

