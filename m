Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374109;
	b=NxGAorfjjX4pTocpPM5hlAd15Hs6q0fQlBF16soMXh7x8niMnftIG4QdEIpk37kSDPmw
	 gE5hKkPL1vGR/g1xDORRjz89WmhAF3gERRXOnbMUr6z+d3t94Yc8qHBkqYTItv5qEOmfj
	 5taf2szTZR6VMhYxiAykavg0uKdZNJ3LEDOq2uQ9z46Cw2E7tlQ2qYRCzdglpEAGC7Xye
	 fIkYtTHxXLq4bJ9pI0NlzWS9PZIKkO9NDupeyyVw5hTjyHK774U4zA6Ti4VO/kPOBdrxJ
	 h2JOXYTjtpH/z3nhbiWFS3E1u3mly93JF2ZwMzakzKwOhWtADoujVzJM68GpX9Kvg0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
	b=w5TV7Dr2D87E9KqdunBrkgYTI4D+rOEjNw6KIU0ksG1ubAuJpsOz339Lp+HRz1q5Z0Av
	 kdpDEhgz6PqfZco1orJHb5/vptGqfLGVRLrWCiVc8AkfxukXEsyoPrQ+CKwOz0SDUWZTu
	 vhRh+GmuhSwefGZGz4hqZy7VFvIAM3zCeEALq9/dCTVZWOF5aVQIei9I0xnxP46yRJif1
	 r1gnhU0S/M4NVUDYhDOjZx2bqGE5E33R9Mkki1JxWvMgNOvXHNZdESWw/Rnhhqkbtjtz6
	 x++2j2FbxiGDomKBn2IwNwm02wsdBmBbcUmVzEYZz7sB434qd/pzD7mcO+IWIUJy06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BKMiPE00;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14002606A33D
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14002606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=BKMiPE00
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492f0a1b685so595464f8f.0
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374106; x=1796978906; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=BKMiPE00lkQh4zhw5MiJIoAvhpzs2QHvlBrsvkQ3zRWaaAWBPefs2OCH0/9BK0d3cx
         wHCPtdBGmY+lGdB5eWWR5jpfyzQ6oKEVl8a19NOkPOWZ4G4AzkMHycNZTzpg9X28PfXB
         pzZD15T0tjo0ed48avFYM3Wue3YZTeQHhaCwLDccsCd7QczpgoBuoD62PppTvr3IB6kN
         otdBdyqiCY8c4EVI7dTGKG5bKQT28JNUs2SmmpbSpNO3z91bdwRCSQtUTJzXIwYTsosO
         897Gdoy9KjZ4iVau+K5Qb/fm7QhSM1jZM8HhMf2L+i4bFkTjWYZXRl6KqShIf1cZsrRP
         p2EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374106; x=1796978906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jsSYgT8A1+R0yRXM/Xa2wY5JSG9WjFCm8ok8ZCO+nBM=;
        b=tKwQOZMxrjcTXkO/s4VwKJiw8yGszGDk7wee2eGSw3bVACQG+nY1i/dK89TEbtkgRn
         SI6seR/XMc4SHSMtFEKc4q3cVJOOmiuXXqsZ/HhfLHrfpbIIhCZ3rwPqwxgJ+YLtR6sL
         kckH6N69gxBVGBkvQkaAgZCS26Xvnm+S37Cu/uIrCb+FVVaxEp+JVbIzV2NDOhIk3QDS
         7sfVE0P5YT7GT/Q1ZgAG/2UWQJIqIrxKpsa+KIKHnaiAr/CHmRZGByZAW9NNmEhK5DPV
         iM2qa1KlHlivpYnfQiCIV2l/AFn74ujts3/TySYR3fsZs0QY99mMOyPe5Dq3G32jvXdt
         8jxQ==
X-Forwarded-Encrypted: i=1; AL+hErHh3y8IYn9ACv0sCBfpk2ATn+zUKeCez8QY8lmMzVQXzpCmBegx5lPZDF1GxW56d92ZMrYAszg=@lists.linux.dev
X-Gm-Message-State: APuU4Z9KnZ0G5AXUsGXbGOWdGDNS0qg7CgylgIXSPP8qbJnm1WiydwnK
	rVE0spg3xMIoCMTXCkI68oUAxCOU0DEtaFPGrjczq+x+Mv9ADUpB6AXzokBBBiBsBP8=
X-Gm-Gg: AZFdTZfgcor5oUTZt5u7Fu7nVl+gwrN8FUnDBQYx6Mg4CG+SRSFsbC6TBR+B/2IE64o
	EkFNhu+SZGVTzozN33BOXDTjGJk/I1TNClcLmAKvw9pCKVdF9NJM33wJSRtIkJg8P8EZerLJVJW
	q5AItTE3oESliwSSkn4kddrvu7qNJ/nFgdeoDusv/vEC+1xHWxxVnwJ9FkN8gySQWRChhlT4Ioc
	Ri/l5ejBHB37fU6q+Sla2KlHGYYda1QpiGkzIC8Yfs5XM2hQ+vPWo6uz/d9W5FpLA+H0+ZBxczh
	iyuMkQNFb0UF/GvxP8n9aSX8hXFqqRC6xN6PZ8+a1KaW+dTrINqiY9w4Lul5/tAqTy+Sl51M3th
	ujDeMhsJrzyZhJKm0X2DxWV5Re9fV6kcJ6nDI9Fj23tt5ORZAHkdPAafJKea45iCf0W9Q0S/lTn
	ZSsxuTqbYWgu3jtSZjQFBxED+IM9+c5m8Bc+vAre+ANubE8O+R2Nhh9R1p0jDDR7bUrDKbDLuRB
	+NA+VGzqc9lauAmv9KGDpvwgSRDO1pTIfLuXUPcfk2DFfLq/3jly86/0HDxgn4ZheEy654/Zjac
	t4W+xRLw/nRLgmAqg5c=
X-Received: by 2002:a05:6000:4312:b0:48d:ba3b:af36 with SMTP id ffacd0b85a97d-4d1eb4f8c10mr2570871f8f.37.1796374106526;
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm3826655f8f.34.2026.12.04.00.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:26 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 04 Dec 2026 11:48:08 +0300
Subject: [PATCH v4 4/9] KVM: arm64: Discard a pending SError when resetting
 a vcpu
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
Message-Id: <20261204-double_exception_v4-v4-4-523921511673@pereq.eu>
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

Resetting a vcpu with the KVM_ARM_VCPU_INIT ioctl keeps a pending
SError.  We used to rely on vcpu_reset_hcr() to clear the SError but
commit f1ff3fc5209a ("KVM: arm64: unify code to prepare traps") changed
it to only reset HCR_EL2 before the vcpu's very first KVM_RUN.

If we reboot a guest while there is a pending SError then KVM delivers
it to the freshly booted guest.

Clear HCR_EL2.VSE in kvm_reset_vcpu().

Fixes: f1ff3fc5209a ("KVM: arm64: unify code to prepare traps")
Cc: stable@vger.kernel.org
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v4: no change
v3: no change
v2: new patch
---
 arch/arm64/kvm/reset.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/arm64/kvm/reset.c b/arch/arm64/kvm/reset.c
index 26081d273408..4b1917b48edc 100644
--- a/arch/arm64/kvm/reset.c
+++ b/arch/arm64/kvm/reset.c
@@ -204,6 +204,9 @@ void kvm_reset_vcpu(struct kvm_vcpu *vcpu)
 	/* Reset system registers */
 	kvm_reset_sys_regs(vcpu);
 
+	/* Discard a pending SError */
+	vcpu->arch.hcr_el2 &= ~HCR_EL2_VSE;
+
 	/*
 	 * Additional reset state handling that PSCI may have imposed on us.
 	 * Must be done after all the sys_reg reset.

-- 
2.53.0

