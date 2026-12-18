Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592900;
	b=FclOjcxMGbcv9xUa5KmTySz2wG7U5FdTviF0b+k5A9tVP96lIgbaWZYHXdJxffz/40eN
	 TM4W7IGO4DCT00ljxd4W/TiABmD0PMP6UDxcig/MpMsOVj4fT5HBr4RjMYhxkzpH7F7lz
	 MGmuO012dckVHx4XFlWyBwWa9TOuNdHN0s96XMSOzjsksNVh5m7QoosH7o2yfginYrrlu
	 YzObcFwubsirQcqEV+jennqeXykW5mXdQDd2vVVTeRhsXPO/LDdbGOAAbuUh4TEr5Ewwg
	 EblGMLacTmqNB6qG6zCNBsmnpbZqdpYI8gFyiVmwl8tiMEUxUbAlpXqacpnnjdykWNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
	b=Lx3s94wJdUR39uD+dJVoID/Olfw66LgLUdcw/Fd1AtbI8Xoce+tYm7WoasV0W/c941Be
	 AiRya4/Xl7oq4QAcIsiybjN8ECoTiWmrU7t7bLTghRPHaRS0rDL8YgjDIrxXUjkrvvN8p
	 IwMBTHTEm6PbvplD1TTvvt5yIrlcYJI4KuUOJTMhD4ThVIrfbHXpoM7yygQZmRRJF9I5T
	 niuQQ9xU34dI5baEvBnPm4QRfRahGnDgjBEgcVcs1i3gJRkRdec3Q0vTlBNNxm4fztzEZ
	 hQzkZMNYP689Zvjzuv7JcPVl2Hf0Gi5/0j22rozn/zU8QQXo+mQbzmDAXZMwQZKOgYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UcYc0nAh;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F298606A32E
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:21:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F298606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=UcYc0nAh
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eb1151b3easo1307757f8f.3
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 03:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592899; x=1798197699; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=UcYc0nAhxG8B6ZBQmQXwz0zdgwhf+wH+QQvQbFz1mCLqCO2UJqeJbJqOa1HTB4bsK2
         cc/l4DRiX6mgJY9y/ux0mNHHPZvCuWmNAHD0WzoEmS/4Nt6OYCpZLxF+i+qFQGyrk/Nt
         hcvuR43gwWGE5ZiJVJ8PI3D4JItJQi99B5VK3bLadMcHLVjP9ZcrlgoeGHuvtJRzUrxF
         lu8Nxp4Opa13jXkc9WsbWMn+fNqLnh2c+uPNid2pUL/KkzjHwEaOE5kEyEKNnavqYq+Z
         wjAEK5rD2OMd7I51+yaZdP9TU8DnlEgyudEo8Zyt8/zf8/hvXfzMIqJ8gxb50enuv4VV
         ZwCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592899; x=1798197699;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eeXxs2yttyCoLbZ90Kff5tTXiE34q5+CYcD+3x6Si2Y=;
        b=0QwpYm9huAL67kWscoG8ohDHCFjAjE23GgUASJ75yeGOA+zMdt8IKnzEmxsZPMXdx0
         KrRnGPZVdzcIF7vcXIxyiYZlDc69aKWvjYZhw6mR2L6wUfsgjKcAsIzSXnaR9dqxbdDR
         Kuj9qmux7fSdRZDPxJMmijUoitymTe52z1OdtxNMFDRdXMDLcRUKvIn6Rba8N3ctWLBw
         GNMhauEZq7doh+qjYt7+puruNoB43477aQnYPHn3ZZFn6yWLUUjtjXFZHAKBgDRlSJhK
         ARdb0XhCmiPCl4qWMEzjllZ8zDF6QxS8vT9nnpab2G3w3yYxxi5053Z1eoSSiGHkLlD0
         DrAQ==
X-Forwarded-Encrypted: i=1; AL+hErEFAMBNtTZ1bY7mW+yu+WXjW/AKOLhaDUHERLKCr61oIVCLLqRye4BYlgR7TY3mRK+1Febo89s=@lists.linux.dev
X-Gm-Message-State: AB4q+uE1n06Agf8KVXPFHWDeleZcQwn0Fkd+IbpiROYzUyyO4FJN9oqF
	ghGQwHfzKffeUIXZLVoNeJAKSR//uygzRJd/IUk/2BYB8VusmvZg+Iyj+4RvRNw0kpo=
X-Gm-Gg: AZFdTZfK8uVOW3t6HE5/VcJ4fZ4/J078wVHwvuWV0eNqCBlyc4WlXn1rvDbIiA5DWYV
	38fzdQwbpJM3uXgqDJ5JvzrHgNfcaXKP0EX2jvnZUsXrU4xx5wgf7GoOc/WetQLR6m7XKmn43Sa
	/eMoZ1dA+lx0Rk1yA9jVrwXy9/oNZq4O7QdMcFOQh+fInXMdzaOLo0o7J9LIlHb8SYNFiC3y8ED
	dIHBkNytvakXhvLAcFT+TMdVeQbdwpjuyMaS1Qyn/wTrvoL4oZh59ZMyB/XoZ7iRqei0JmmY2gR
	D2VlaN4BpHUvh5NCA2ghlfGu9t8dcCPMLdEgjjWPTkH76NGjLp2KUYEclIpgLvwjmvxbMXiJ+iR
	rS+0A1VcrFj3OdGyqeZZFqLnGnyOCUqqyub/t6GcpeOlHGarbIdDsX1KpwBf5iOful5dSWqLzH5
	GrtOIe4mbADyZaJRQEIIUS5ftxlgJlqnDYGP9Zm0kki8fco2C1MWbmELEQjiZOTjLbbCWFs+Ez4
	xcOOWuUYn8IvRbmPpLSlqQ2lhL9wP493u3jq+VK0gDRAS5lnvRrLD6dOz5Y6vp1J5vnviS8gtm6
	fpxoCwhkFchw+pcywgKjxYxiO3DeKJKXkZkkfWOVeMCnNA5OgeEVvuOQKFf17nM=
X-Received: by 2002:a05:6000:45ca:b0:4ec:278:9e1f with SMTP id ffacd0b85a97d-4ec1df53df8mr6600235f8f.12.1797592898865;
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12308885f8f.18.2026.12.18.03.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:38 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:06 +0300
Subject: [PATCH 4/5] KVM: arm64: selftests: Update the mixed REDIST_REGION
 and REDIST test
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
Message-Id: <20261218-vgic-setup-v1-4-b4fac7ab895f@pereq.eu>
References: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
In-Reply-To: <20261218-vgic-setup-v1-0-b4fac7ab895f@pereq.eu>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>, 
 Sascha Bischoff <Sascha.Bischoff@arm.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Dan Carpenter <dan@pereq.eu>
X-Mailer: b4 0.16.0

This selftest checks for bugs where we mix the old
KVM_VGIC_V3_ADDR_TYPE_REDIST and new KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION
redistributors.  It registers a REDIST region first followed by a
REDIST_REGION, but it uses index 0, which is rejected by the index check,
not the mixing check.  Add a REDIST_REGION with index 1.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 tools/testing/selftests/kvm/arm64/vgic_init.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/tools/testing/selftests/kvm/arm64/vgic_init.c b/tools/testing/selftests/kvm/arm64/vgic_init.c
index 5752ddedbaf8..fbf79032d619 100644
--- a/tools/testing/selftests/kvm/arm64/vgic_init.c
+++ b/tools/testing/selftests/kvm/arm64/vgic_init.c
@@ -237,6 +237,12 @@ static void subtest_dist_rdist(struct vm_gic *v)
 					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
 		TEST_ASSERT(ret && errno == EINVAL,
 			    "attempt to mix GICv3 REDIST and REDIST_REGION");
+
+		addr = REDIST_REGION_ATTR_ADDR(NR_VCPUS, 0x100000, 0, 1);
+		ret = __kvm_device_attr_set(v->gic_fd, KVM_DEV_ARM_VGIC_GRP_ADDR,
+					    KVM_VGIC_V3_ADDR_TYPE_REDIST_REGION, &addr);
+		TEST_ASSERT(ret && errno == EINVAL,
+			    "attempt to mix GICv3 REDIST and REDIST_REGION index 1");
 	}
 
 	/*

-- 
2.53.0

