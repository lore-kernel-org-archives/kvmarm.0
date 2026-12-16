Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415333;
	b=K7It8c0BGvd5QputA6M4u3V8vzHJmOUv2aaf739tQJLUrTZUsOn/YIo5XLJYuVOFJTUk
	 JmsKv6iCdcjEnb+GVnX3E3P1tJngp7vRzt/y0X7nmj0KUbIMJgsYJp4iH0gM8a+kWqdeF
	 osGep4sEeU7jHQy2m/JIU2mktIKXvG11LlC1UwzI7BzjmUSfkwsVmwQ6lOtgV6JeYObhJ
	 rNHvkWS6LkxipdWrkmWrq0d9sgiQWg2eyngA4VCV6fy6zEv5LwlJuLypl3MdQznmQmIOt
	 fwdkzvzoelTuWxgM837/qGz3t/vMmTLI7DuQw7ffyTpuJpqiO8g9OQMz+5FURL8BYog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MnxNF/5yfJgK3pFmar8QnobQk02iPAGrh5sri9tvhy0=;
	b=pzqlWi2/T+97MqSB97bpaMIp8mpJohS+BhnD049PdqYXCyzKtGsgIX7WckWpTu8EOVBM
	 g/Mq8toBD2I/UrZIlLzIVsBcWCUxknfa3UC0eNDayUnamak1cfMJh9nNnJnGE6dwrB0OF
	 Vky969B0TvOOTFh3qEKvukByRQPT7qLp+L6V2M90j4ecNvDLJajHcGhyxZu8ECbSE0IMZ
	 +naoICdlqC1+75YYXtZX2D3OMYCJzb61sMnXARNqz2kHL404Yn0tjqkeFc9SELu6eJOSR
	 qGdEnLxnNR7459heaeQye/IlUp9qGkLQj40z14TvuMD7EBIKeCB/GJ5dIDubTLbZJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="UCtdPP/A";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF0C606A324
	for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 10:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF0C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UCtdPP/A
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1330959f8f.2
        for <kvmarm@lists.linux.dev>; Wed, 16 Dec 2026 02:02:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797415331; x=1798020131; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MnxNF/5yfJgK3pFmar8QnobQk02iPAGrh5sri9tvhy0=;
        b=UCtdPP/AMyD9xhD9Hqsh4N1BVETSkONJ4IfTp041/bvNzNj2E30ACv52kLePnhc8VE
         3e2pE0j9D+OLgXZtpLuTt+tnd1uUbtQbSijyuMXdpg4JrU3Q7MbvUuTO/chlCvctWeY2
         cwP+UJpqDUQmuCajZiJ6CoprAymkdqLyr6X38jRCqzNnJ8EWmYJn9zb+v2phf24jUC0M
         iYSNzjKHgjzYADi2VXNJpeFheISqas5C2hdPw/8f9Keqb2MvD23QExoGnAr+vhU2s0Zl
         nD9Tz+T240fs7rBZDBRoLysK4Z1nQsgNXuyz/bbxt8wl5yZj1DDbAF+z78Zb2V/D34rj
         6a2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415331; x=1798020131;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MnxNF/5yfJgK3pFmar8QnobQk02iPAGrh5sri9tvhy0=;
        b=C+1SwXebS5eWSNC7EWSgJE47Fdj1WTH48QvePkPIMVswQYdj/JJxt0Y77njSTECAkb
         ap/nZESNw4JM9H79E1Qo52+qAaCqD79dMNnvYZPMFb5LgsFE4Xu/4HLX901bH9N/lUz7
         PY5Q5sgZi1Z/ny/FXFSS8aV1KNmPKu3TB8i7HAWsKRibGfjifLQKBZ3VmFolmSxyong+
         9ZFiYXgc431UcnfDAnx5bJDlCBYLo4gWxl5eRVPAAxm5uQ1xmofsWXGxpCjWvyBbp4HP
         iSk0oGi5tgcyc8lbkL9E1ZWKXHmBQsbg7gLVp2qhXCieoHhV24xCqLaZbY7xL5HXxCDV
         Rz2w==
X-Forwarded-Encrypted: i=1; AL+hErHUfx/tMM4NZopk0fo3k/7eUTsiO75qE6qKKGhenSRYJ86GfwSFWJuZpWeYyzzCSUWMFSjA54w=@lists.linux.dev
X-Gm-Message-State: AB4q+uHEs8Q5IDcWzD0wjCuP64hhsEsUzTdZZH4P0lTdkA0Q/dSLwH7M
	Uj493livdGqK7emG8dfYX0q5iZgn+RfGVgaDYw1w2vb+5TDyWS1GQwTm9uCXWac6/TA=
X-Gm-Gg: AZFdTZeqVZacq4NZDKgJ7NZUNaabK4dTqqVLIIMmoBdE1MvvQ8Te+PjgS9CyW6qC5Eq
	WK/rgTXfPakKbLiFWW90pGd8CcbuAlx9Ub2Fwtd/H4k49AeU6/g0EVnmvIZLgm4xfx03Fed9vxV
	T4MAsoS2xlTmb4bgp17zizheNp0//UKdPFw+SsH+VLO+xaU8tliETeqMonBBnRy9Dy6QIDqFBV1
	5xClyox8w+GhdphMyJuq0Kg+E/n4wxMZ9LEgZBg8GLgxOzqsYYFTsiJSjc4IKLLFJOY/k7X0E02
	yGKpPmVzZtPqXKqFLDHU39Qqj8oMbH0kExwgvEibesv6q6KmmtBDmXhoFg6IiBWks1mkYr/gvI8
	nH39YETwqko6kaJADV1OAWkz1PcYbjhdEz3SyctaZ8fNlCduMIgMGc/wm+a2u/o2kW4RyUElk6P
	aaK5rTyBKbYYoycqSS3G3CCkYgF9sHF9WfaV7rCGGXX3sq2EwUBzI5iOgYyK5BtET02mSX4Onxb
	rqbDbqQGrpx1CeOm8BEfiON3lL0FyFG3ANX/alKUTf6qxrJMcM1u7PX+wkXxcPJjpwVzxqJqSUh
	5agbKMTZeANYYv12WuV9OV7JtHZ9H6MeM01Jd9vT3A==
X-Received: by 2002:a5d:6f0b:0:b0:48d:facb:5937 with SMTP id ffacd0b85a97d-4ea7a886af6mr2637865f8f.7.1797415330593;
        Wed, 16 Dec 2026 02:02:10 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb38a70583sm440023f8f.15.2026.12.16.02.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:02:10 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Wed, 16 Dec 2026 13:01:29 +0300
Subject: [PATCH v2 3/4] KVM: arm64: vgic-v2: Fix __is_be() for EL0 accesses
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
Message-Id: <20261216-vgic-v2-proxy-v2-3-2f9b7b54a699@pereq.eu>
References: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
In-Reply-To: <20261216-vgic-v2-proxy-v2-0-2f9b7b54a699@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This is similar to commit 69adec18e94f ("KVM: arm64: Fix reporting of
endianess when the access originates at EL0"), where the endianness of
EL1 and EL0 are different.  The SCTLR_ELx_EE bit is the endianness for
EL1 and SCTLR_EL1_E0E is the endianness for EL0.  0 means little endian
and 1 means big.  The __is_be() function assumes that we are in EL1 but
we could be in EL0.

It is very hard to trigger this bug.  You first have to have a GICv2
host whose GICV region isn't page aligned which means KVM doesn't map
GICV into the guest.  Then the guest kernel has to map its GIC CPU
interface into userspace.  Finally, EL0 and EL1 have to use different
endianness.

Test SCTLR_EL1_E0E for EL0 accesses in __is_be().

Fixes: bf8feb39642b ("arm64: KVM: vgic-v2: Add GICV access from HYP")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
v2: new patch
---
 arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
index fe931c6b8817..bfa593174f23 100644
--- a/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
+++ b/arch/arm64/kvm/hyp/vgic-v2-cpuif-proxy.c
@@ -17,10 +17,14 @@
 
 static bool __is_be(struct kvm_vcpu *vcpu)
 {
+	u64 bit;
+
 	if (vcpu_mode_is_32bit(vcpu))
 		return !!(read_sysreg_el2(SYS_SPSR) & PSR_AA32_E_BIT);
 
-	return !!(read_sysreg_el1(SYS_SCTLR) & SCTLR_ELx_EE);
+	bit = vcpu_mode_priv(vcpu) ? SCTLR_ELx_EE : SCTLR_EL1_E0E;
+
+	return !!(read_sysreg_el1(SYS_SCTLR) & bit);
 }
 
 /*

-- 
2.53.0

