Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592904;
	b=eOfY4l/7KRxCWk+bOmvW5uaJOUuB5MqoqDa7rDCdm3sqFKEEarg2AyjfKag3sYsKdrwO
	 F1QXEz+w4ItLFhW/58Xq2wG7GFc+ROVFCAC0JjQv1k/BPpwo4F6hYIE0scV0I7DFHQE8U
	 rQyj0T+6owzX0og4dCASXl+Znr08bO2OHjOP6Tq8k6pZIy/5oYd7bq8NglHl/ZS61JR0N
	 q5mAaM63Brdred4H+pTQ46xaujnK3V2ueuC68m7GuQIUOYqpNlXQFLK2siX87r1x7EKwt
	 8Jyui5Fw0tQZJnul4UJRrqVT8JrNTeCo+ZgQCnc993PUoyK66grMpxySX/ulYVgSU5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
	b=Fjrt3BiyXohsgzUB0rcoaaiPkhdF95xcjsJnPCqaNbEUK7WQppO7Kdq86yejyjUVkzda
	 YfZw9k+xYFGoCvJPydrEOSGwMF3fNr6oEODkDf3WMvnYDY91TSppoWk7fgwWf6flI5aQJ
	 MMQTgJlnzP72KQ+sVwYuNVt7plVCGO6EX+SzjkagfM6b0VPQax8XqlGYlqN1kz7PbqSGF
	 QEwKAHj8k0FlLlRozk8Ib514dyt4Lf9T31bgqBY/KEGinjjrHeRyf8sKaB/1GyWu8nFA+
	 JinC1oHD1fJTJZ0H0ZhBF6YBO4/FMOUxPQx5pLBjO/EJDAXKVTjNvuzWGt0hdB5+X8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=IsXcNi1j;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A8E606A334
	for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 11:21:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A8E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=IsXcNi1j
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso4636615e9.0
        for <kvmarm@lists.linux.dev>; Fri, 18 Dec 2026 03:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797592902; x=1798197702; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=IsXcNi1jIJazHIrrvlSeYa2DXRbl+a4v+RxH+ZaOZJfrkvle29P/N7iLNbSg3HREsG
         e3RCXCcAhQp8hVeJfcoUhNcac+88OpbH+D7kooMktunL18nqkYYg2vyIt5pf1qzwMU2R
         M5KlkCGNoqAxgw98AfPeTpN0jEv9I1SnjQA3MVTBvo70xDASdKfHf0jLmbDEd7H5TZ7A
         srvNAxga2xQA2YRpRkRrc6S2ECmsUG3wW5/5jId3Q+bTqEP/z8pFuxwzFWaMjdn+9Uuw
         QLFcYboHW6CQ0Y2XU0cNxabopvNfmNne+TaKcPi7A4gverYGkYrFKzh9p9KI/1R+nsrg
         YaKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592902; x=1798197702;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VeDE/B8Yk0lA+2uKIMcfIgduYEGlEII9Kq4U3E+GSCc=;
        b=ksIiJ5828ViXyxcgAiOmO7GNyRcArJ5kdV8k3qjrBalYqgQonr5zn7OPbYaNGclWTT
         6WTQmL005v+56XlWUgwtDnjFG/0PKmvTwmdYSzpX/zua77BrQCw+SGkSnQsy3Rz2DUHe
         KT9PI/4hMh5T1isjujWbesfqJmIOPqr9AVXAFmDQlS5WzcgiDptyHQAbgTUMMsOSqK29
         cRusOCkTii9A/oiv4uy6MhHFNRK+8Xn9Txj9bfGXPJvfiaqktXe8nYS5xYeCmgW4jl87
         bJfcQOLN+bxzlMVj110KVeqgIOzP4CIf0nc507/l3NdUqAbbo8ey+7yvR/vBbu6E8Ini
         2oyA==
X-Forwarded-Encrypted: i=1; AL+hErGnRPdsJjt24+uBQdLkp3kOMNfSPzIiSXpuUqZgIvu5nPrnZM3Xh+gX3GvzlQfzIeeJ4IPUsZk=@lists.linux.dev
X-Gm-Message-State: AB4q+uGZLL0sX8S013bh6Q3imqWywj3Mw8l0RjYAIAXbnME4YIBSUbO9
	1ctesaHPsGyfFpZBQYN+79eOeqcem/BCZ25LcMxVc6P/z20nW8uZ0DK1gKBqggvq+1A=
X-Gm-Gg: AZFdTZdxYoP4xz5VH3ZNTC1gKUk8ex8V3Odpat/C7frmw+TLflLIufAI+k7S+PI5+JK
	grpNsNV5w9RiISH1Yo5vi5AzkBX7lfqM1mZhN2Q5YTgV6gMuc079aHpw3yqbvq14moGOVWO2Yug
	7hbbj03jCX32RgcYctPde1/1yMc8Z/7DF0mZnI6cfAq9aDQ0lV+k94s6KaYDEE1nxh19oqox2sg
	eLJtAZVj6t3+56eFhFJ7vLKvl1qwzo2oA0HPRbRHx10FZGbXD0tlDq4xBGSH4TteM1cdZC/21oT
	EvG9AmqljtZrPXeAKJK8K7MPkJAcR83H29wBU7wTyL3O8xj3gbmKChpRtjbee+7Wvi6ixr0h21y
	s18WpLRuWpCXonIVAmMXhBcxvEEwHtpg/ASL/cHyAz8Q9ktZEhZ8bRxOIpDddWqezW7eNhxTIJl
	d7fpw6r+7xTFRqAnZK9uIrxEeqYBQ6JME6gbORbz8bo+l+73u2lJZQMq3gw9McG5lTUNhXXAkH4
	IixzbSERG1SabjzT+ZF2ml7ErpYKOVCigiYbjBX1dV2pUftPpb2tlk15poK7odNg1q11v84yE4R
	fyhILuTpi3PDxO9T57uMr8vj0vS18OaVROkHSRRD0A==
X-Received: by 2002:a05:600c:2d2:b0:4bd:912e:4f43 with SMTP id 5b1f17b1804b1-4bd98fec4a5mr103954215e9.4.1797592901809;
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm20240493f8f.7.2026.12.18.03.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:21:41 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Date: Fri, 18 Dec 2026 14:21:07 +0300
Subject: [PATCH 5/5] KVM: arm64: vgic-v5: Read the VM id after the init
 check when saving ISTs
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
Message-Id: <20261218-vgic-setup-v1-5-b4fac7ab895f@pereq.eu>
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

This is a correctness fix and not a real life fix.

The vgic_v5_irs_save_ists() function has a race condition because it
reads the VM id before it takes kvm->lock and config_lock and checks
vgic_initialized().  A VMM could race KVM_GET_DEVICE_ATTR against
setting KVM_DEV_ARM_VGIC_CTRL_INIT.  The vm_id would be read as 0xffff,
but then the other thread finishes the init and vgic_initialized()
returns true.

A VMM which does this gets what it deserves.  But the bug is also easy
to fix by only reading the vm_id after the vgic_initialized() check has
passed.

Fixes: f9846846c4df ("KVM: arm64: gic-v5: Implement save/restore mechanisms for ISTs")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 arch/arm64/kvm/vgic/vgic-v5.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-v5.c b/arch/arm64/kvm/vgic/vgic-v5.c
index 91810fbd99af..a7604256fe80 100644
--- a/arch/arm64/kvm/vgic/vgic-v5.c
+++ b/arch/arm64/kvm/vgic/vgic-v5.c
@@ -1388,7 +1388,7 @@ static int vgic_v5_validate_ist_attr(struct kvm *kvm,
 int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 {
 	struct kvm_vgic_v5_ist ist_attr;
-	u16 vm_id = vgic_v5_vm_id(kvm);
+	u16 vm_id;
 	u32 statusr;
 	int ret = 0;
 
@@ -1406,6 +1406,8 @@ int vgic_v5_irs_save_ists(struct kvm *kvm, struct kvm_device_attr *attr)
 		goto out_unlock;
 	}
 
+	vm_id = vgic_v5_vm_id(kvm);
+
 	ret = vgic_v5_copy_ist_attr(attr, &ist_attr);
 	if (ret)
 		goto out_unlock;

-- 
2.53.0

