Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374097;
	b=K+PK4PbWNXeUkUebBoxc+vfvbqkLLcfKMuwg6eB06+Ye+1WKtnZ0PGTeCFhzbUYM1rWL
	 TsS/cjpNBUGx1zWK7BA2RmdPf6majFURPMZbcC22TIvJYjE4qdiPolqsZ4cJKrRwnD1Ny
	 g90DQpL5xRqqoauFjsyHslFfziNCbU6QvoivDCXk9x50+MUzKP2Kgrqn01FyJHPcpcaJR
	 mLpg4YMItrCtO6+tKoJRDPfeh0QhJ6dl4cy1SeCjSB2QqOeg8aXgfIZSVHdDXoX8Lz2nT
	 3RmeU4UxcA7R/6w3sdSP566AHEkTurBtQM1qCpDUgoyEX9yXrEvs3F7oBrbIE5JAWCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
	b=qE/oaVXQtXN2+dIs0FV92NnqnwgRtbpN7vqdXFbOlNU9/2R4TqgRr7TubX5LGe8dNlMX
	 4tCXLmK6pMvHgj/KopK2UObqPV1DVU105kX6n/d3wyAN8Q1DYn2x+eOuvQLauSg8PJWYS
	 Yn1Vp/JJTGfGAke8AgYJABEkOR+LYCR8Bn0kLDmQt6vrVCOuP5xKdjxpWXEmemB8oLZJ7
	 evNb6zGCsFZhQxvE8pN8IYlAlavy0/nQbWNuLPr4DuHdYRvI5Nfhx+XOdWjONKoNQTFrZ
	 wXAoAxvMhnAmbREGBkrQUF5K2JR/Tjnbww687omCJccEXyr7jX5Ti5Mr1G94Qtov0lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Bo8l5LT0;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14D9606A685
	for <kvmarm@lists.linux.dev>; Fri,  4 Dec 2026 08:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14D9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=Bo8l5LT0
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492f0a1b685so595248f8f.0
        for <kvmarm@lists.linux.dev>; Fri, 04 Dec 2026 00:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796374095; x=1796978895; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=Bo8l5LT0y/VlAMvMYGObRut2tKIcWfXVv0MH0stbQFULDku6ucoCos664TUMv25FSR
         uEmhxHTtc46qcopTFbxem7MG1v9MlFKuOANh5iwQ+tCXarVJilbJb9jOvmLi02Cr95JS
         eNiogFaSVvH/yDbhqvtwTVSK5alPtyW0XFzezFk/XO1y9/l0eDJ3yIO8AqL0fgMkPXWW
         J2ByQFA2JgrXIi5tega+SEjewIsKd+gY661rFbVHUrVzbojbhIpi0Wk3l4ObWfu+FfeM
         8AntiD3udJYhCaVflBVga1H6pSZZtW6W98caNKUCPk2OgDNymcNfh1h0DnoHjxoBxXf9
         BmCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374095; x=1796978895;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHQKVs8Dmd6T9olc3xYyL8pxqerAAqj+0VSRLpfJqR0=;
        b=EzQLttIFtSP1vVust2keCAahpZMIZGoI4DldFXztlnDCJ5Srw/VbR3gfxqq1r1ejV5
         cSzp9hcwmGWEu/iF8pvuHadF39kaHvoyNgOuVmUOrcbgFUspjkwD0JfxSGbZdD6aR4s/
         V9X0BGXSRBiYQyRdKb2SvxgC/UJuT99jPlD9qdS3PNnr2SOTOG7JYOuNoSVs2Tkf39Rk
         yDo3JZ9OFPbYcsSQ5x1qZ3OnwB0xq0aEdNDgQc5ChrWb/u4zHSgURj7ZOgaHDTzLrUic
         PQD6f0y3K9tBsJBFcci2oDRYydHYK4sqS6VxV8DSTJK/FSxIXoEHmCObDaNRHR6Ap/+4
         zv0Q==
X-Forwarded-Encrypted: i=1; AL+hErEoZlgGw2Xy4PUG0gx122AUqRUlWShYZgg+OLC37/tM8cjxMoKW7wXwLAojB3erdDoE2ZrpW10=@lists.linux.dev
X-Gm-Message-State: APuU4Z9PXYKCtcIASjtcf4aMba6iz+SEoW3JlCAeYnk8UbEFH/7seDrA
	PX231wbFOdaS2ixZvTg9h6BTAsVxru59uqrsP3OAG+mjViqgHfnLu7AzNZV54Cv6+Pg=
X-Gm-Gg: AZFdTZfYaqEW6jbza6THsP03ehdzJcBxUyCVWZVoGeERADvh+OE30fkDArIs6hwg5r6
	eWGx3Hatc1+u900cAuourh6+sn0q4QVDVH4mV7QZuMKCdshjEgceeCz/Vq+8wqvVnP59o/l2ss8
	sEIC6IlZYO109Nq476QarE2jVmC9PCWWtiXa/x5J5NJA7sA8AZ3PQxwaA0H/XFjg2ldk4FslMda
	K6NH/0hJIUS1wzpLT1AebJzrXBgSRKYwI5IPylTyQwjZ+MhI8IqXfcLoa3eu0GhAWvs65soH/z4
	Nw+NzlBLkDIHp7AzdPFW4cY0RAFo8CstHhbwrV9WJcHTYGdy3N4VJAfjSgh0lSY6idsObbdN7XY
	u02mdRlh0nbdfTm4ArVYxDiw8kbBRHGgu1UbmfOcfTFrJS8s+dNB0v5aqtqE8QDkOHrP+yZKNpt
	SClc/XmLrZFmOMAuUaei9YseUvH+4ATKta85BXcUm/BnXM7JDu4sTfRfO0No0/85V7zW/PaeXid
	FKhv81NbXiaV0KiNV9ILBUHOBx5gywsdHYXJUFPA0mxX0KEvMOq7YIsd+eKHvcwveRAIrhDhwt3
	B/0eeOD9U1L/o+f/5KA=
X-Received: by 2002:a05:6000:387:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4d1dcb0ce87mr2644412f8f.0.1796374094905;
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d168a63852sm4003744f8f.0.2026.12.04.00.48.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:48:14 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH v4 0/9] KVM: arm64: Fix kvm_reset_vcpu() and SError
 handling for nested virt
Date: Fri, 04 Dec 2026 11:48:04 +0300
Message-Id: <20261204-double_exception_v4-v4-0-523921511673@pereq.eu>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22MQQqDMBQFryJ/3UCSStVepRRJ4rOmlCj5KoJ49
 ybt1uU85s1OjOjBdC92ilg9+zEkKC8FucGEF4TvEpOW+qa0vIpuXOwHLTaHaU5yu5bC1nUDWfW
 qUYrSc4ro/farPp5/5sW+4eacyoY1DGGjCW7I02k0KXQcX8vrhkSiAAAA
X-Change-ID: 20261203-double_exception_v4-b889e07f1911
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
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

Our formal proof work at Pereq found a way to trigger a WARN() by
injecting two SErrors.  That single patch evolved into 8 fixes and
a self test.

Changes in v4:
  Remove a pointless comment from patch 3.
  Add Steffen's R-b tag to patches, 3 and 4.
  Fix a Sashiko bug in the selftest.

Changes in v3:
  PATCH 1: KVM: arm64: nv: Use a vcpu request to reprogram the PMU
  This is a new patch.  Sashiko found a sleeping in atomic bug.  Move
  kvm_pmu_nested_transition() to a vCPU request to fix this as Oliver
  Upton suggested.

  PATCH 3: KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
  Do this in kvm_reset_vcpu_core() which is the shared helper with s390
  as Suzuki Poulose suggested.

  PATCH 6: KVM: arm64: nv: Replace a pending SError when injecting a new one
  Improve the commit message as Oliver requested

Changes in v2:
  Added 7 new bug fixes and a selftest.
- Link to v2: https://lore.kernel.org/all/20261125-double_exception-v2-0-224689d8a764@pereq.eu/

Included in v1:
  [PATCH v2 7/8] KVM: arm64: nv: Re-inject a stored SError after the exit is handled
- Link to v1: https://patch.msgid.link/20261123-double_exception-v1-1-cd82b59a232d@pereq.eu

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (9):
      KVM: arm64: nv: Use a vcpu request to reprogram the PMU
      KVM: arm64: Drop an incomplete MMIO access when resetting a vcpu
      KVM: arm64: Reset SP_EL1, ELR_EL1 and SPSR_EL1 when resetting a vcpu
      KVM: arm64: Discard a pending SError when resetting a vcpu
      KVM: arm64: nv: Discard nested SError in kvm_reset_vcpu()
      KVM: arm64: nv: Replace a pending SError when injecting a new one
      KVM: arm64: nv: Don't deliver a pending SError to the wrong guest
      KVM: arm64: nv: Re-inject a stored SError after the exit is handled
      KVM: arm64: selftests: Test that a vcpu reset clears the vcpu's state

 arch/arm64/include/asm/kvm_emulate.h           |   8 +
 arch/arm64/include/asm/kvm_host.h              |   1 +
 arch/arm64/kvm/arm.c                           |   4 +
 arch/arm64/kvm/emulate-nested.c                |  18 ++-
 arch/arm64/kvm/inject_fault.c                  |  10 ++
 arch/arm64/kvm/nested.c                        |  16 +-
 arch/arm64/kvm/reset.c                         |   5 +
 tools/testing/selftests/kvm/Makefile.kvm       |   1 +
 tools/testing/selftests/kvm/arm64/vcpu_reset.c | 211 +++++++++++++++++++++++++
 9 files changed, 262 insertions(+), 12 deletions(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20261203-double_exception_v4-b889e07f1911

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

