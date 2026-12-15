Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320588;
	b=WeqlFYfUDFFFkCdyKGWj4+rHDut7cEE7i6lUVHZBRMxaOaFdnfA+QbCJ+X3uNDRVRMhj
	 YJLtrk7qSGj/i0hLKCX42hPZTtu02eGOXIC6eHYTMlSqub6HNF6W9LFHqy7+T4//9GScK
	 tDx0qQBXFwi9z1XaZ4T3AUFSIgQRNd6FP8z7VxC1nvTfnsJR3RiBCRKywBv/9Y5e3K6i9
	 RkQSaohywIn23RiXenFWLo0ePFrm907PhzuOm+S/ZhhRjwL3gMS87p/uwXCG0HWnzomQ8
	 9+p8bvzOZ72hpNbUKts2jGkdu4Bemj9DmPAXlGaQiOP1gpVUIIJ/xGY8fbbiAAeV8Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
	b=FrqiIVXliU+3CejHnLxy90fYVdZ0hVzFo0sHjlsf8lzHm+I6oVCreGvLj5pEBDbDYZab
	 M3ponyyPCswk4+7XyEOKxC5tiQ5gjSbz30dibtEqU2aiERukJxWfjWC5C3sw69ND9Gx7L
	 rmMTWi6q3VQtwXSoesiJXnmVeZGfCuJrBoeiiiu5Q7TTwC6T9JPlcWdAVaEtJA9617PFh
	 mYWyFDTvUMd6wkguQLiZcka2GA04bYxRDNwYo/ZvUyWlCs3JG2+0Rjsb3YrvhRVgAO+5W
	 5QCNQZiRn08nI/nb0bgJVZhRnJ6NfYAwXMI+a+2m31VNAfT6ocr5J6i/DgCoHJRbtng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="OQY/kG74";
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C48D8606A31D
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 07:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C48D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=OQY/kG74
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a9be758734so235454f8f.1
        for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 23:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1797320586; x=1797925386; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
        b=OQY/kG74p1rRwx10+C3Z4ykAdSgIDyphVaYZt39LSpfWNidHMp72SV07pjANX5W5XO
         NS9X3Quwr1LzdmpDCeEpU9XBlcmZ6IWTdxtzny6IGBMPzey/CtgfFdvgPGs/bBhMW993
         ioPZDMlGcx/tZ7Sg/QBGm9Jfxc1b1K+IFRq3OlUbdMZKA0GSFElgV0/0TCVXUGWSfe89
         JmHqvOb+vsA73FiQjbCbPBt6gVoISApGuuZbZGgo3Psiz3crubl0dADvlNC/hP4u1pmD
         ycueCaqnQ2yqcMya6d1ThisPGNdWbK3Z/4WarcvI9gMeeM4bx4qa1kb40Ir/Q69OFJhh
         aKbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320586; x=1797925386;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c5eR5JYDRtzJdUo80F2tzX00e8ZwrK7QFZ81jRCn4Hk=;
        b=D7FbQHYQzT2GYVlIybgQCiCB9u0ry6gEli3vHCMMk3g/iUVdGaThZXNioUZiG3Utwb
         9X5IknI8DLhYcOIkmUiIT6q4ef0HhHEAmuq1NgLZAqKqQ2YhpXou50s3WTaqUg9BbRx1
         xMvyFEbxaVyM3eubcl8HUDZ6LlqPdoLhMge7leKCOzsbpg/8/rpgi5gE45hfrc1GL5p7
         81viKroN+OOuRpi3geJLOZ2z/0XDHJ9klRqO7vQqI0xIEshd4euZQonxmPhEk6eRzlnB
         2Fd37H5PFb+tsEkuDjFVoIAYpm5Gyv1e+t/Begpxe4oVjmcUIgDsrm7KeyIwPhQLbJip
         l3JQ==
X-Forwarded-Encrypted: i=1; AL+hErHaYX8yfwYuoeTqW8O2d78TCNzICruMziKnyf1vcIx8Rk57uKjvDUVlYgRI5j0TDRkKIwY8n6k=@lists.linux.dev
X-Gm-Message-State: AB4q+uGYmKx4R202OmXm0fwA4umfgIUocM/IUXCA3nfP9YXA8sQKUpmo
	Et/SDM0tjvvS9KvNbFuiWO/J8P/i6kmUd4mDhkW6YKCwTaTBytV/iCYuAHhrBCiO9Peej1MmPo4
	kCklAiBmp3Q==
X-Gm-Gg: AZFdTZfrJC9x+cfguR++eJsybkN5lIKueUQVIWzzLf4tLRHwhE44HEW7LezrwRNkG5B
	VlvpssFXlb/gvtaBcu/i1gCK0SjiZy27B0d7I8kl/rYe6vA0ROZGzh/qUwYxNz4wmPR+eVJ8t87
	zTfcPZYB3Vb/1P9lzy1fs/Bmo+Pblqmp/EZSgV1ureN773+LJLRoUSQxGot0NowbdwzQItP479r
	Ps8QlWFAdZVVL8QhAB/HiIxjL5m/GXA7hSkAb2dACIs+I5x3CcjEwDPn3mygo9VUhaUjMUo+jrb
	NcUpVi2vJMud7pdUkj7EQ7LQA4zqVszJF57y0+Qx1w4Kkjaigvs3TyqESxO0oNZ9dTP/rwC/NJ2
	tNXhMQkWizSQiKY3aRy/2l/GAu9GdxdXjRkbrj6cPo26PtOhOPi1DLNQ8CzlrdnFh72Wz2f6Oc9
	Jx8MPvHTAe5tePEJ0ZfqjlJbm7kVffIV72wzxV1q/+jhlWEqRBNWouXW7iRX/1PB+BfVW4680XW
	jSgMdiUTOaiToU4/3+ToNSKxISd2UqYIEV2b00HeubPwEGDfWv6b5ZsKgIJADg8gspo4dWZNPWN
	pUiZqUS9ukb7+25+tDRh+r3u2pqw/rAOUNL+cmVZ7w==
X-Received: by 2002:a05:6000:4907:b0:4cd:ce7d:f3c with SMTP id ffacd0b85a97d-4e924c51b39mr1992864f8f.9.1797320585565;
        Mon, 14 Dec 2026 23:43:05 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429a11sm1843318f8f.18.2026.12.14.23.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:43:05 -0800 (PST)
Date: Tue, 15 Dec 2026 10:43:01 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Marc Zyngier <maz@kernel.org>
Cc: Oliver Upton <oupton@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH] KVM: arm64: vgic-v2: Don't emulate GICV accesses for a
 VM without a vgic
Message-ID: <ayDvhcAkodpVRXO7@stanley.mountain>
References: <20261214-vgic-v2-proxy-v1-1-8d79c1ff3305@pereq.eu>
 <86h5gfvkf6.wl-maz@kernel.org>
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
In-Reply-To: <86h5gfvkf6.wl-maz@kernel.org>

On Mon, Dec 14, 2026 at 05:31:09PM +0000, Marc Zyngier wrote:
> On Mon, 14 Dec 2026 15:05:01 +0000,
> Dan Carpenter <dan@pereq.eu> wrote:
> > 
> > The __vgic_v2_perform_cpuif_access() function needs to test for if
> > guests have a GICv2, just like how __vgic_v3_perform_cpuif_access()
> > tests for if you have a GICv3.
> > 
> > It's pretty hard to call this function without a GICv2.  You need a
> > GICv2 host whose GICV region isn't page aligned.  For example, a
> > 64K-page host booted with ACPI.  Then you would have to run QEMU with
> > kernel-irqchip=off.  A configuration configured this way prints a
> > warning in dmesg:
> > 
> > GICV region size/alignment is unsafe, using trapping (reduced performance)
> 
> This would appear at boot time, without even using any VMM, right?
> 

Yes.

> >
> > In that configuration u32 reads and writes to the first 4k page of
> > flash go to GICV registers.  Instruction fetches work so the firmware
> 
> What flash? What firmware? It really feels like you are assuming
> something here, but I can't tell what. Are you expecting something at
> 0, which is conveniently messing with a comparison with
> VGIC_UNDEF_ADDR?

Yeah, sorry.  If you don't create a vgic the vgic_cpu_base is at 0x0
instead of VGIC_ADDR_UNDEF.  But that's also where QEMU puts its
flash.

I *knew* that something was wrong with this setup and wanted to add a
test for if (vgic_cpu_base == 0) but that doesn't work because that's
a legal address and there is a selftest which puts the vgic's CPU
interface at 0x0.  Now I think the fix is to do what's in this patch and
also send a separate patch which does:

diff --git a/arch/arm64/kvm/vgic/vgic-init.c b/arch/arm64/kvm/vgic/vgic-init.c
index 7050e274b742..85b9347b44ff 100644
--- a/arch/arm64/kvm/vgic/vgic-init.c
+++ b/arch/arm64/kvm/vgic/vgic-init.c
@@ -54,6 +54,8 @@ void kvm_vgic_early_init(struct kvm *kvm)
 	struct vgic_dist *dist = &kvm->arch.vgic;
 
 	xa_init_flags(&dist->lpi_xa, XA_FLAGS_LOCK_IRQ);
+	dist->vgic_dist_base = VGIC_ADDR_UNDEF;
+	dist->vgic_cpu_base = VGIC_ADDR_UNDEF;
 }
 
 /* CREATION */
