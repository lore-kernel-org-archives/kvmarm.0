Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605701;
	b=NZiHKAJ+VrHSx1h/4ZOKmxxiBgcPtSphKMNr9BCD7y4tYXGppQsNyhbnOZnU6u+0NQ8k
	 7okdhhwvOTHFixILsLis6M9NNXiLcDznnDIcoEilZnEkRn0iUjN/DfFt05T7LQym9xT6l
	 WQRBxr1HB2Csg6QlD3u4UgwUcR0DnWfLpW+NlXbHwC1xm1c650BN9Uq81c8VM0bXmVC5T
	 XE6l4+uJlLW0pt+UTs5S53fUzLW5Xe7pu6A711s4gYlBmEItbw+ReirXjMsYWNy3nKEMx
	 VpvKHA/eH8em+e+Si1Jo9sxcZVfI4rK11Rng1P+E5JDISJii/lGsAK3/xemwyQdTupA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605701;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=rr7JdpD2s82YqBX1eceTeebwVNF7u4blExw4mprhd88=;
	b=GGNI7prfEYx5GhTKJVYmSOcOW9Ssze0+IozEIyqM1fwA58M8R8b8ewQXSB0btmNqZSST
	 KbEuhVJfSwxthJxn4Hsdtp32q+O/SgEZddkQhmZPDfpBd9ITER6XSZYJzWrEz9KDFp3T1
	 e2wQ+rJFOXdROWACNSCiof83iVmB9YTFi4yuTKKZ+3rCySz5821lay6OSTSFsh2xOxG32
	 Uuf2G7e+oO+PwMneoGlYbQe0C0C9kqwhiWVOwkqKlqsB1tQFE1QdZv8mJ4H2SPxF/SzTB
	 DBQr4JJopouf6fY5bbxl02oT1QTXQbMoHfa5Zitxpy7nDClui1JzHoVtvsCwnu0BZ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btLJhf5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6901B606A68A;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=btLJhf5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3431F000DD;
	Fri, 18 Dec 2026 14:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797605701;
	bh=rr7JdpD2s82YqBX1eceTeebwVNF7u4blExw4mprhd88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=btLJhf5x9t/i+Wg14iaaHUu3GupRK78m8EO9AOjIMRYN7ddnJL9jZrIDOTXZ4Z1Pr
	 ESNhd+lwi+FfS+ruGHZoHlF1JnMlJDPhWEgIpPfp6GHxImC/CMcTTdulNphhdY0Hwb
	 SWBT287xf7zzNQftY1U6P3Y1as5q4sUKlaLVhB5uv8wCbYd+DtNy156qkI5A3OyMcT
	 na7jKu2YD7pmVaIS3we9z0Q1Zc/cE/gUBZCvRW6EgNhmMJ+mT1HxfeI0RUrh9ZCUBo
	 eHzOcxr95StYJy4bhBMw713e1VN3IzeIqztd71+xQzAnKssyg1ms65omCtiYXSbJ82
	 +LfEJcTsTfjNw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xeZMJ-0000000DBAg-2YoS;
	Fri, 18 Dec 2026 14:54:59 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Sascha Bischoff <sascha.bischoff@arm.com>,
	Jia He <justin.he@arm.com>
Subject: [PATCH 8/8] KVM: arm64: vgic-v3: Unblock WFI when enabling the distributor
Date: Fri, 18 Dec 2026 14:54:54 +0000
Message-ID: <20261218145455.3631025-9-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218145455.3631025-1-maz@kernel.org>
References: <20261218145455.3631025-1-maz@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, sascha.bischoff@arm.com, justin.he@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

Similarly to what is being done for GICv5, wake-up from WFI when
the distributor becomes enabled, reloading the state as needed.

Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-mmio-v3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/vgic/vgic-mmio-v3.c b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
index a3ab7090159fc..7d1cf4b7c6b88 100644
--- a/arch/arm64/kvm/vgic/vgic-mmio-v3.c
+++ b/arch/arm64/kvm/vgic/vgic-mmio-v3.c
@@ -154,7 +154,7 @@ static void vgic_mmio_write_v3_misc(struct kvm_vcpu *vcpu,
 
 		if (vgic_supports_direct_sgis(vcpu->kvm) &&
 		    was_enabled != dist->enabled)
-			kvm_make_all_cpus_request(vcpu->kvm, KVM_REQ_RELOAD_GIC);
+			__vgic_reload(vcpu->kvm);
 		else if (!was_enabled && dist->enabled)
 			vgic_kick_vcpus(vcpu->kvm);
 
-- 
2.47.3

